From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atuin requires postgresql 14
Date: Sun, 16 Jul 2023 23:06:28 +0000
Message-ID: <243647.c1637211530@nixpkgs.nixlore.dev>
In-Reply-To: <243647@nixpkgs.nixlore.dev>
References: <243647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243647#issuecomment-1637211530
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunik1 I use the module as 
```
  services.atuin = {
    enable = true;
    host = "0.0.0.0";
    openRegistration = false;
  };
```
on unstable, which results in PostgreSQL 14 being used with no other manipulations. I also have no other `postgres` options declared other than the ones added by the `atuin` module. I verified the Postgres version being used is 14 by 
```
[root@atuin:~]# systemctl status postgresql
● postgresql.service - PostgreSQL Server
     Loaded: loaded (/etc/systemd/system/postgresql.service; enabled; preset: enabled)
     Active: active (running) since Sat 2023-06-17 12:07:15 CDT; 4 weeks 1 day ago
    Process: 280263 ExecStartPre=/nix/store/f54zrvc9cyhvbp4cpr9f6q3yjxl34c29-unit-script-postgresql-pre-start/bin/postgresql-pre-start (code=exited, status=0/SUCCESS)
    Process: 280305 ExecStartPost=/nix/store/n8mpgy1q88y0xhankbc44rzc62ih4j42-unit-script-postgresql-post-start/bin/postgresql-post-start (code=exited, status=0/SUCCESS)
   Main PID: 280267 (postgres)
         IO: 0B read, 0B written
      Tasks: 9 (limit: 38405)
     Memory: 29.1M
        CPU: 10min 21.494s
     CGroup: /system.slice/postgresql.service
             ├─280267 /nix/store/v2wcahxwihjikrz0yh2l8znz1arfzi87-postgresql-14.8/bin/postgres
             ├─280299 "postgres: checkpointer "
             ├─280300 "postgres: background writer "
             ├─280301 "postgres: walwriter "
             ├─280302 "postgres: autovacuum launcher "
             ├─280303 "postgres: stats collector "
             ├─280304 "postgres: logical replication launcher "
             ├─378772 "postgres: atuin atuin [local] idle"
             └─378773 "postgres: atuin atuin [local] idle"
```
It seems like 23.05 should default to 14 as well though -- if you actually ended up with 11, possible it's being influenced by some other option?
