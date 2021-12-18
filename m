From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mysql_cant_create_custom_datadir_except_default_value_?= =?utf-8?q?=EF=BC=9F?=
Date: Sat, 18 Dec 2021 00:49:53 +0000
Message-ID: <151093.c997110902@nixpkgs.nixlore.dev>
In-Reply-To: <151093@nixpkgs.nixlore.dev>
References: <151093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151093#issuecomment-997110902
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I notice you have `services.mysql.dataDir` commented it. If so then the directory won't be created.

Sorry, I 
I got it wrong， this is the right setting：
  services.mysql = {
    # user = "root";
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

I got this ：
● mysql.service - MySQL Server
     Loaded: loaded (/nix/store/qb0c265yg7rymkhhkbrpyjavcq3hbhk7-unit-mysql.service/mysql.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sat 2021-12-18 08:43:57 CST; 2min 29s ago
    Process: 6291 ExecStartPre=/nix/store/wvc0hhik0q4m0948v2h16v21i481ichy-unit-script-mysql-pre-start/bin/mysql-pre-start (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 148ms

Dec 18 08:43:57 prehonor mysql-pre-start[6292]: mysqld: Can't create directory '/ah/prehonor/Programmers/mysql/data_2/' (OS errno 13 - Permission denied)
Dec 18 08:43:57 prehonor mysql-pre-start[6292]: 2021-12-18T00:43:57.475833Z 0 [Warning] [MY-000081] [Server] option 'table_definition_cache': unsigned value 60 adjusted to 400.
Dec 18 08:43:57 prehonor mysql-pre-start[6292]: 2021-12-18T00:43:57.479586Z 0 [Warning] [MY-010143] [Server] Ignoring user change to 'mysql' because the user was set to 'root' earlier on the command line
Dec 18 08:43:57 prehonor mysql-pre-start[6292]: 2021-12-18T00:43:57.484167Z 0 [System] [MY-013169] [Server] /nix/store/9ciijxc3m591zasjnxyhfyrq8v1bv6rk-mysql-8.0.26/bin/mysqld (mysqld 8.0.26) initializing of server in progress as proc>
Dec 18 08:43:57 prehonor mysql-pre-start[6292]: 2021-12-18T00:43:57.500244Z 0 [ERROR] [MY-013236] [Server] The designated data directory /ah/prehonor/Programmers/mysql/data_2/ is unusable. You can remove all files that the server adde>
Dec 18 08:43:57 prehonor mysql-pre-start[6292]: 2021-12-18T00:43:57.501023Z 0 [ERROR] [MY-010119] [Server] Aborting
Dec 18 08:43:57 prehonor mysql-pre-start[6292]: 2021-12-18T00:43:57.504718Z 0 [System] [MY-010910] [Server] /nix/store/9ciijxc3m591zasjnxyhfyrq8v1bv6rk-mysql-8.0.26/bin/mysqld: Shutdown complete (mysqld 8.0.26)  Source distribution.
Dec 18 08:43:57 prehonor systemd[1]: mysql.service: Control process exited, code=exited, status=1/FAILURE
Dec 18 08:43:57 prehonor systemd[1]: mysql.service: Failed with result 'exit-code'.
Dec 18 08:43:57 prehonor systemd[1]: Failed to start MySQL Server.
