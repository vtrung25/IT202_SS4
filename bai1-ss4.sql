create database quanlyss4;
use quanlyss4;
create table Student (
student_id char(10) primary key,
full_name varchar(50) not null,
date_of_birth date not null,
email varchar(50) not null unique
);
create table Teacher(
teacher_id char(10) primary key,
full_name varchar(50) not null,
email varchar(50) not null unique
);
create table Course (
course_id char(10) primary key,
course_name varchar(50) not null,
descrip varchar(100),
number_of_sessions int not null check (number_of_sessions > 0),
teacher_id char(10) not null,
foreign key (teacher_id) references Teacher(teacher_id)
);
create table Enrollment (
student_id char(10) not null,
course_id  char(10) not null,
enroll_date date,
primary key (student_id, course_id),
foreign key (student_id) references Student(student_id),
foreign key (course_id) references Course(course_id)
);
create table Result (
mid_score decimal(4,2) CHECK (mid_score BETWEEN 0 AND 10),
final_score decimal(4,2) CHECK (final_score BETWEEN 0 AND 10),
student_id char(10),
course_id char(10),
primary key (student_id, course_id),
foreign key (student_id) references Student(student_id)
);
insert into Student values
('sv01', 'Nguyen Viet Trung', '2003-01-15', 'trung@gmail.com'),
('sv02', 'Nguyen Dinh Son', '2003-03-20', 'son@gmail.com'),
('sv03', 'Nguyen Duc Anh', '2002-12-05', 'ducanh@gmail.com'),
('sv04', 'Phan Thuan Thanh', '2003-07-18', 'thanh@gmail.com'),
('sv05', 'Dinh Quang Huy', '2002-10-30', 'huy@gmail.com');
insert into Teacher values
('gv01', 'nguyen van minh', 'minh@gmail.com'),
('gv02', 'tran thi lan', 'lan@gmail.com'),
('gv03', 'le quang hung', 'hung@gmail.com'),
('gv04', 'pham thi ha', 'ha@gmail.com'),
('gv05', 'do van long', 'long@gmail.com');
insert into Course values
('kh01', 'lap trinh c', 'lap trinh co ban', 30, 'gv01'),
('kh02', 'lap trinh java', 'java co ban', 35, 'gv02'),
('kh03', 'co so du lieu', 'sql va thiet ke csdl', 40, 'gv03'),
('kh04', 'lap trinh web', 'html css javascript', 45, 'gv04'),
('kh05', 'mang may tinh', 'co ban ve mang', 30, 'gv05');
insert into Enrollment values
('sv01', 'kh01', '2024-09-01'),
('sv01', 'kh02', '2024-09-02'),
('sv02', 'kh03', '2024-09-01'),
('sv03', 'kh01', '2024-09-03'),
('sv04', 'kh04', '2024-09-04'),
('sv05', 'kh05', '2024-09-05');
insert into Result values
(7.5, 8.0, 'sv01', 'kh01'),
(6.5, 7.0, 'sv01', 'kh02'),
(8.0, 8.5, 'sv02', 'kh03'),
(5.5, 6.0, 'sv03', 'kh01'),
(7.0, 7.8, 'sv04', 'kh04');
update Student
set email = 'viettrung@gmail.com'
where student_id = 'sv01';
update Course
set descrip = 'lap trinh java nang cao'
where course_id = 'kh02';
update Result
set final_score = 9.0
where student_id = 'sv02'
and course_id = 'kh03';
delete from Enrollment
where student_id = 'sv03'
and course_id = 'kh01';
delete from Result
where student_id = 'sv03'
and course_id = 'kh01';
select * from Student;
select * from Teacher;
select * from Course;
select * from Enrollment;
select * from Result;

