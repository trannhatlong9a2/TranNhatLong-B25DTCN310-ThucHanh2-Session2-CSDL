create table Persons (
	personID tinyint not null primary key,
    firstName varchar(255) not null,
    lastName varchar(255) not null,
    email varchar(100) unique,
    address varchar(255),
    city varchar(255)
);
create table hobbies (
	id tinyint primary key,
    name varchar(100) check (length(name) > 4),
    personID tinyint,
    foreign key (personID) references Persons(personID)
);
alter table Persons
	add phone varchar(20);
alter table Persons
	drop column city;
select * from Persons;