create database person_hobby;
use person_hobby;
create table person(
	personId int primary key,
    lastName varchar(255) not null,
    firstName varchar(255) not null,
    email varchar(100) unique,
    address varchar(255) not null,
    city varchar(255) not null
);

create table hobbies(
	id int primary key,
    hobbyName varchar(100) check(hobbyName > 4),
    personId int not null,
    foreign key (personId) references person(personId)
);

alter table person
add phone varchar(20) not null,
drop column city;