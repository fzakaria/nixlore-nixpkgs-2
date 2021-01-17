From: "tewfik-ghariani" <tewfik-ghariani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Extend zabbix-server module to initialize remote databases
Date: Sun, 17 Jan 2021 17:28:06 +0000
Message-ID: <109654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109654
X-GitHub-Login: tewfik-ghariani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, the zabbix-server module allows the initialization of mysql/postgresql databases only of the **createLocally** option is set to _true_

I would like to extend the *preStart* section to allow the execution of the SQL init queries while specifying the Database host, username and password.

Ref : https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/zabbix-server.nix#L275


### Steps to reproduce

In my case in particular, I am trying to launch an RDS Database instance and an EC2 instance hosting zabbix-server

The provisioned RDS DB instance is created empty and the "zabbix-server" unit cannot find the proper schema

```
Jan 17 11:57:53 machine zabbix_server[22803]:  22803:20210117:115753.489 ******************************
Jan 17 11:57:53 machine zabbix_server[22803]:  22803:20210117:115753.489 using configuration file: /nix/store/b1linahqv1z38kcrjhvx3l4qgc21kafi-zabbix_server.conf
Jan 17 11:57:53 machine zabbix_server[22803]:  22803:20210117:115753.493 [Z3005] query failed: [1146] Table 'zabbixDB.users' doesn't exist [select userid from users limit 1]
Jan 17 11:57:53 machine zabbix_server[22803]:  22803:20210117:115753.493 cannot use database "zabbixDB": database is not a Zabbix database
Jan 17 11:57:53 machine systemd[1]: zabbix-server.service: Main process exited, code=exited, status=1/FAILURE

```
I am using nixops as the deployment tool and everything is working fine except for the zabbix database initialization 

## Technical details


I tried to create a separate **init-db** unit or even extend or override the **preStart** section but ran into many issues


_Example of what would be added_

```
        # DB Params
        db_user="${resources.rdsDbInstances.zabbix-rds-db.masterUsername}"
        db_pwd="$(cat /run/keys/zabbix-pwd)"
        db_host="${resources.rdsDbInstances.zabbix-zabbixServer-rds-db.endpoint}"
        db_name="${resources.rdsDbInstances.zabbix-zabbixServer-rds-db.dbName}"
        if [[ "${rdsEngine}" == "mysql"  ]]
        then
          echo "Mysql Database"
          db_tables=$(mysql -u $db_user --password=$db_pwd -h $db_host -e "USE $db_name; SHOW tables;" | wc -l)
          if [[ $db_tables == 0 ]]
          then
            echo "Importing initial schema"
            cat ${pkgs.zabbix}/share/zabbix/database/mysql/schema.sql | ${pkgs.mysql}/bin/mysql -u $db_user --password=$db_pwd -h $db_host
            cat ${pkgs.zabbix}/share/zabbix/database/mysql/images.sql | ${pkgs.mysql}/bin/mysql -u $db_user --password=$db_pwd -h $db_host
            cat ${pkgs.zabbix}/share/zabbix/database/mysql/data.sql | ${pkgs.mysql}/bin/mysql -u $db_user --password=$db_pwd -h $db_host
          else
            echo "Tables already exist."
          fi
        fi
```

I wonder if it would be an easy change to add new boolean option choosing whether or not to run these sql/postgresql init queries 

cc @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109654
