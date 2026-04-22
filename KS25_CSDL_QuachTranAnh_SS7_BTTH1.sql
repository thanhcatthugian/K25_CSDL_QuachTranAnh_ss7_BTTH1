drop database if exists ss7btth1;
create database ss7btth1;
use ss7btth1;
create table departments(
id int primary key auto_increment,
deptName varchar(50) not null,
rating varchar(50) not null
);
create table employees(
empId int primary key,
empName varchar(50) not null,
phone char(10) not null unique,
kpiScore int not null,
deptId int not null,
foreign key(deptId) references departments(id)
);

insert into departments(deptName,rating)
values
('Sales','Excellent'),
('HR','Good');
insert into employees(empId,empName,phone,kpiScore,deptId)
values
(101,'Nguyễn Văn Tuấn','0901112233',85,1),
(102,'Trần Mai Phương','0912223344',92,1),
(103,'Lê Hoàng Phúc','0923334455',75,2),
(104,'Phạm Hải Yến','0934445566',88,2);


select empName,kpiScore 
from employees
where kpiScore >(
select avg(kpiScore)
from employees
);

select * from employees
where deptId in (
select id
from departments
where rating = 'Excellent'
);

select empName,phone
from(
select empName,phone
from employees
)as EmployeeContacts;