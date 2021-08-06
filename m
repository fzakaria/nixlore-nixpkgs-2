From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: init/migrate db in startup script
Date: Fri, 06 Aug 2021 11:49:12 +0000
Message-ID: <132882.c894205623@nixpkgs.nixlore.dev>
In-Reply-To: <132882@nixpkgs.nixlore.dev>
References: <132882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132882#issuecomment-894205623
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, just ran the failing test locally and it succeeded!
```
server # [   16.208773] mysql-start[981]: 2021-08-06 11:47:53 0 [Note] Reading of all Master_info entries succeeded
server # [   16.213520] mysql-start[981]: 2021-08-06 11:47:53 0 [Note] Added new Master_info '' to hash table
server # [   16.218364] mysql-start[981]: 2021-08-06 11:47:53 0 [Note] /nix/store/xjp6ihmj2qwk0lisswc77blrdc2z6sbc-mariadb-server-10.5.11/bin/mysqld: ready for connections.
server # [   16.224539] mysql-start[981]: Version: '10.5.11-MariaDB'  socket: '/run/mysqld/mysqld.sock'  port: 3306  MariaDB Server
server # [   16.469334] systemd[1]: Started MySQL Server.
server # [   16.471680] systemd[1]: Starting gitea...
server # [   19.125209] gitea-pre-start[1040]: 2021/08/06 11:47:56 ...dules/setting/git.go:101:newGit() [I] Git Version: 2.32.0, Wire Protocol Version 2 Enabled
server # [   19.128884] gitea-pre-start[1040]: 2021/08/06 11:47:56 cmd/migrate.go:31:runMigrate() [T] AppPath: /nix/store/0xhjc8hyzxlsl5bdjps9dlz94wq14axy-gitea-1.14.5/bin/gitea
server # [   19.132941] gitea-pre-start[1040]: 2021/08/06 11:47:56 cmd/migrate.go:32:runMigrate() [T] AppWorkPath: /var/lib/gitea
server # [   19.142946] gitea-pre-start[1040]: 2021/08/06 11:47:56 cmd/migrate.go:33:runMigrate() [T] Custom path: /var/lib/gitea/custom
server # [   19.146470] gitea-pre-start[1040]: 2021/08/06 11:47:56 cmd/migrate.go:34:runMigrate() [T] Log path: /var/lib/gitea/log
server # [   19.149022] gitea-pre-start[1040]: 2021/08/06 11:47:56 ...om/urfave/cli/app.go:277:Run() [I] PING DATABASE mysql
server # [   19.151266] gitea-pre-start[1040]: 2021/08/06 11:47:56 ...ations/migrations.go:357:Migrate() [I] [SQL] SELECT `TABLE_NAME` from `INFORMATION_SCHEMA`.`TABLES` WHERE `TABLE_SCHEMA`=? and `TABLE_NAME`=? [gitea version] - 871.34µs
server # [   19.212416] gitea-pre-start[1040]: 2021/08/06 11:47:56 models/models.go:220:NewEngine() [I] [SQL] CREATE TABLE IF NOT EXISTS `version` (`id` BIGINT(20) PRIMARY KEY AUTO_INCREMENT NOT NULL, `version` BIGINT(20) NULL) DEFAULT CHARSET utf8mb4 ROW_FORMAT=DYNAMIC [] - 66.158129ms

----SNIP----

server # [   36.482885] systemd[1]: Started gitea.
server # [   36.485217] systemd[1]: Reached target Multi-User System.
server # [   36.488375] systemd[1]: Startup finished in 4.904s (kernel) + 31.572s (userspace) = 36.477s.
server: waiting for TCP port 3000
server # [   36.727663] gitea[1087]: 2021/08/06 11:48:14 cmd/web.go:82:runWeb() [I] Starting Gitea on PID: 1087
server # [   36.731376] gitea[1087]: 2021/08/06 11:48:14 ...dules/setting/git.go:101:newGit() [I] Git Version: 2.32.0, Wire Protocol Version 2 Enabled
server # [   36.734902] gitea[1087]: 2021/08/06 11:48:14 cmd/web.go:126:runWeb() [I] Global init

```
