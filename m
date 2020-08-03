From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: add statements option to replace initialDatabases, ensureDatabases, and ensureUsers options
Date: Mon, 03 Aug 2020 08:33:09 +0000
Message-ID: <94048.c667888270@nixpkgs.nixlore.dev>
In-Reply-To: <94048@nixpkgs.nixlore.dev>
References: <94048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94048#issuecomment-667888270
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code:
```
let
  unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
in
```
is it possible to move this code to `nixos/modules/services/databases/mysql.nix`?
So that as a result in `nixos/modules/services/backup/automysqlbackup.nix` it would be something like this:
```
      statements = ''
          create database if not exists `${cfg.database.name}`;
          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
        '';
```
