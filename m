From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mysql_cant_create_custom_datadir_except_default_value_=EF=BC=9F?=
Date: Fri, 17 Dec 2021 13:25:39 +0000
Message-ID: <151093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151093
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mysql config segment：
services.mysql = {
    user = "root";
    enable = true;
    package = pkgs.mysql80;
    #dataDir = "/ah/prehonor/Programmers/mysql/data_2";
    configFile = pkgs.writeText "my.cnf" ''
      [mysqld]
     #   datadir=/ah/prehonor/Programmers/mysql/data_2 # /var/lib/mysql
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
when nixos-rebuild switch ， getting 
Can't create directory '/ah/prehonor/Programmers/mysql/data_2/' (OS errno 13 - Permission denied)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151093
