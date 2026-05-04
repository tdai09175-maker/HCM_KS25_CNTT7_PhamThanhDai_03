create database MechKeyStore;

use MechKeyStore;

create table Products(
product_id int auto_increment primary key,
product_name char(50),
product_band char(50),
price decimal(10,2) check (price>0),
inventory_quantity int check (inventory_quantity>0)
);

create table Customer(
customer_id int auto_increment primary key,
customer_name char(50),
customer_email char(50) unique,
customer_phone int not null unique,
customer_adress varchar(50)
);

create table Orders(
order_id int auto_increment primary key,
customer_id int,
order_date date not null,
total_money decimal(10,2),
Foreign Key (customer_id) references Customer(customer_id) on delete cascade
);

create table Order_detail(
product_id int,
order_id int,
primary key(product_id,order_id),
total_borrow int not null,
price decimal(10,2),
 Foreign Key (product_id) references Products(product_id) on delete cascade,
 Foreign Key (order_id) references Orders(order_id) on delete cascade
);

alter table Products
add category char(50);

alter table Products
rename column product_band to manufacturer;

drop table Order_detail;
drop table Orders;


insert into Products(product_name,manufacturer,price,inventory_quantity,category) values
('tivi','aula',2000000,9,'dientu'),
('tulanh','toshiba',28000000,5,'dientu'),
('maygiat','panasonic',2500000,50,'dientu'),
('lovisong','panasonic',26000000,60,'dientu'),
('bepdien','panasonic',25000000,40,'dientu');

insert into Customer(customer_name,customer_email,customer_phone,customer_adress) values
('hai','hhhh@gmail.com',009876554,null),
('ha','ha@gmail.com',009833354,'manthien'),
('hao','hao@gmail.com',005556554,null),
('tung','ttt@gmail.com',006666554,'levanviet'),
('dai','ptd@gmail.com',009888554,'tranhungdao');

insert into Orders(customer_id,order_date,total_money) values
(1,'2026-04-30',24000000),
(2,'2007-05-30',25000000),
(3,'2007-04-30',22000000),
(4,'2007-05-30',23000000),
(5,'2007-04-30',30000);

insert into Order_detail(product_id,order_id,total_borrow,price) values
(1,1,20,22000000),
(2,2,23,26000000),
(3,3,16,35000000),
(4,4,15,15000000),
(5,5,30,25000000);

update Products
set price = price*1.1
where manufacturer='alula';

delete from Customer
where customer_adress is null;

select * from Products
where price between 1000000 and 3000000;

select * from Products
where manufacturer='aula';

select customer_id,total_money from Orders
where total_money >5000000;

select * from Products
where inventory_quantity<10;




