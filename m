From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zabbixWeb could not connect to a database
Date: Mon, 01 Nov 2021 11:57:29 +0000
Message-ID: <144104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144104
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix tells ZabbixWeb to use file_get_contents function for retrieving DB password from file. And seems that it adds a newline symbol to a password string so auth failing.
```
        services.zabbixWeb = {
                enable = true;
                virtualHost = {
                        hostName = "zabbix.localhost";
                        adminAddr = "webmaster@localhost";
                };
                server.address = "localhost";

                database.type = "mysql";
                database.host = "127.0.0.1";
                database.name = "zabbix";
                database.user = "zabbix";
                database.passwordFile = zbxMysqlPassFile;
```
zabbix.conf:
```
<?php
// Zabbix GUI configuration file.
global $DB;
$DB['TYPE'] = 'MYSQL';
$DB['SERVER'] = '127.0.0.1';
$DB['PORT'] = '3306';
$DB['DATABASE'] = 'zabbix';
$DB['USER'] = 'zabbix';
$DB['PASSWORD'] = file_get_contents('/etc/nixos/creds/mysql-zabbix');
```
[root@box:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3834.88b914e7e43 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3834.88b914e7e43, nixos-unstable-21.11pre323079.2cf9db0e3d4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144104
