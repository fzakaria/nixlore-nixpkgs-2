From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redmine: Add SQLite support
Date: Sun, 26 Mar 2023 19:46:26 +0000
Message-ID: <223290.rc1148631947@nixpkgs.nixlore.dev>
In-Reply-To: <223290.patch.cdd8bc1ba21b@nixpkgs.nixlore.dev>
References: <223290@nixpkgs.nixlore.dev> <223290.patch.cdd8bc1ba21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223290#discussion_r1148631947
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -12,12 +12,14 @@ let
> [...]
> +      database: ${if cfg.database.type == "sqlite3" then "${cfg.stateDir}/database.sqlite3" else cfg.database.name}
> +      ${optionalString (cfg.database.type != "sqlite3") ''
>        host: ${if (cfg.database.type == "postgresql" && cfg.database.socket != null) then cfg.database.socket else cfg.database.host}
>        port: ${toString cfg.database.port}
>        username: ${cfg.database.user}
>        password: #dbpass#
>        ${optionalString (cfg.database.type == "mysql2" && cfg.database.socket != null) "socket: ${cfg.database.socket}"}
> +      ''}

The indentations are wrong now. Any suggestions on how to write this differently?

```
production:
  adapter: mysql2
  database: redmine
  host: localhost
port: 3306
username: redmine
password:
socket: /run/mysqld/mysqld.sock
```

The configuration with SQLite looks good.
```
production:
  adapter: sqlite3
  database: /var/lib/redmine/database.sqlite3
```
