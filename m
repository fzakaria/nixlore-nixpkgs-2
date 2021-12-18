From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mysql_cant_create_custom_datadir_except_default_value_?= =?utf-8?q?=EF=BC=9F?=
Date: Sat, 18 Dec 2021 01:25:17 +0000
Message-ID: <151093.c997117920@nixpkgs.nixlore.dev>
In-Reply-To: <151093@nixpkgs.nixlore.dev>
References: <151093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151093#issuecomment-997117920
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I changed setting：
services.mysql = {
    user = "root";
    enable = true;
    package = pkgs.mysql80;
    dataDir = "/ah/prehonor/Programmers/mysql/data_2";
    configFile = pkgs.writeText "my.cnf" ''
      [mysqld]
        datadir=/ah/prehonor/Programmers/mysql/data_2 # /var/lib/mysql
        socket = /tmp/mysql.sock
        plugin-load-add=auth_socket.so
        user=root
        port=3306
        character_set_server=utf8mb4

        performance_schema=OFF
        skip-external-locking
        max_connections=10
        performance_schema_max_table_instances=60
        table_definition_cache=60
        table_open_cache=16
        innodb_buffer_pool_size=16M
  '';
   
  };
I got same error.
Filesystem           Type     1K-blocks      Used Available Use% Mounted on
devtmpfs             devtmpfs    608884         0    608884   0% /dev
tmpfs                tmpfs      6088820    119064   5969756   2% /dev/shm
tmpfs                tmpfs      3044412      6428   3037984   1% /run
tmpfs                tmpfs      6088816       816   6088000   1% /run/wrappers
/dev/sdb2            ext4     122031060  43741420  72047784  38% /
/dev/dm-9            ext4      30832548  22621380   6621920  78% /var
/dev/sdb1            vfat        523248     25288    497960   5% /boot
/dev/mapper/vg-home  ext4     463404848 233076096 208795796  53% /gh
/dev/mapper/vg-nopt  ext4      20511312     45092  19401260   1% /opt
/dev/mapper/vg-nhome ext4     205899752  80439112 115986204  41% /home
/dev/mapper/vg-ahome ext4     308587328 203370636  90499376  70% /ah
/dev/mapper/vg-ntmp  ext4      10255636     98592   9616372   2% /tmp
tmpfs                tmpfs      1217760        60   1217700   1% /run/user/1000

ls -al /ah
total 28
drwxr-xr-x  4 prehonor users  4096 May  1  2020 .
drwxr-xr-x 22 root     root   4096 Oct 13 09:52 ..
drwx------  2 prehonor users 16384 Oct 29  2019 lost+found
drwx------ 16 prehonor users  4096 Dec 13 12:53 prehonor

ls -al /ah/prehonor/
total 188
drwx------ 16 prehonor users   4096 Dec 13 12:53 .
drwxr-xr-x  4 prehonor users   4096 May  1  2020 ..


ls -al /ah/prehonor/Programmers/
total 234224
drwxr-xr-x 15 prehonor users      4096 Dec 17 20:35 .
drwx------ 16 prehonor users      4096 Dec 13 12:53 ..

ls -al /ah/prehonor/Programmers/mysql/
total 24
drwxrwxrwx  6 prehonor users 4096 Dec 18 09:18 .
drwxr-xr-x 15 prehonor users 4096 Dec 17 20:35 ..
