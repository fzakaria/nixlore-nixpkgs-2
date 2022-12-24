From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sat, 24 Dec 2022 09:45:15 +0000
Message-ID: <201780.rc1056784301@nixpkgs.nixlore.dev>
In-Reply-To: <201780.rc1050234856@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.rc1050234856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1056784301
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

They should use sqlx under the hood if I got it right from the code. Then the database format should like
`<Database type>://<user>:<password>@<host>/<dbname>` eG. `postgres://postgres:password@localhost/test`. Accepted databases should be `postgres`, `mysql`, `mssql`, `sqlite`.
But honestly I am not completely sure if you tried to ask that.
Beside that we could also add assertion so that this just supports postgres with a passwordless login, which is far from perfect but at least something useable, if the database and the nextcloud are on the same machine.
