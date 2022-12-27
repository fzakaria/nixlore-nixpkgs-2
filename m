From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Tue, 27 Dec 2022 20:17:21 +0000
Message-ID: <201780.rc1057894441@nixpkgs.nixlore.dev>
In-Reply-To: <201780.rc1050234856@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.rc1050234856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1057894441
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,57 @@
> [...]
> +        SOCKET_PATH = cfg.socketPath;
> +        LOG = cfg.logLevel;
> +      };
> +      postStart = ''
> +        ${config.services.nextcloud.occ}/bin/nextcloud-occ notify_push:setup ${nextcloudUrl}/push
> +      '';
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/notify_push --glob-config ${config.services.nextcloud.datadir}/config/config.php";

https://docs.rs/sqlx/0.6.2/sqlx/sqlite/struct.SqliteConnectOptions.html
https://docs.rs/sqlx/0.6.2/sqlx/postgres/struct.PgConnectOptions.html
https://docs.rs/sqlx/0.6.2/sqlx/mysql/struct.MySqlConnectOptions.html

There should be all things with examples which are accepted my the connection options.
The `sqlite::memory::` and `sqlite:data.db` are (on my opinion) 2 super dump short cuts and are allowed as the underlying implementation accept them. As there is a respective "full uri" alternative, at least on my opinion i would ignore them for this.
Beside the needs to translate the postgres db type, we should (as far as i see) be able to map the nextcloud configs directly to a database url for the environment variable.

Here is the impl of what notify_push does to read it. https://github.com/icewind1991/nextcloud-config-parser/blob/main/src/nc.rs#L134
icewind seems to be a nix fellow, as there is a flake.nix in that repo and he has joined the nixos organization.
Maybe he can give some input if needed.
