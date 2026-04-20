use homework_ss5;

create table restaurants(
	restaurant_id		int primary key,
	restaurant_name		varchar(255) not null,
    address_id 			int not null,
    rating				float(2,1) not null,
    
    constraint fk_tx_address
    foreign key (address_id) references address(address_id),
    
    constraint chk_tx_rate
    check (rating > 0.0 and rating < 10.0)
);

create table address(
	address_id			int primary key,
    district			varchar(255) not null
);

delete from restaurants;

insert into restaurants
values
	(1, 'Mi Cay', 1, 6.0),
	(2, 'Bun Bo Hue', 2, 3.0),
	(3, 'Com Ga', 3, 9.0),
	(4, 'Com Ga', 1, 2.0);
    
insert into address
values
	(1, 'quan 1'),
	(2, 'quan 2'),
	(3, 'quan 3');


select 
	restaurant_name, 
	address_id, 
    rating
from restaurants
where address_id = 1 or address_id = 3 and rating > 4.0;
-- vì câu lệnh and có độ ưu tiên cao hơn hơn or nên sẽ xét điều kiện là quận 3 và rating > 4 sau đó lấy quận 1 với bất kỳ rating nào
-- cách sửa: thêm dấu ngoặc cho or để ưu tiên chạy điều kiện chọn quận trước
select 
	restaurant_name, 
	address_id, 
    rating
from restaurants
where (address_id = 1 or address_id = 3) and rating > 4.0;