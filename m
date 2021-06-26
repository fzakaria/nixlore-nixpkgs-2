From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 23:07:34 +0000
Message-ID: <126531.rc659235910@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659224182@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659224182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659235910
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,167 @@
> [...]
> +      after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ cfg.package-api ];
> +      restartTriggers = [ configFile ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

The first part is correct. The second not really (if I understood it correctly). The files are stored in `/var/lib/private/...` and symlinked to `/var/lib/vikunja` (the `StateDirectory`) with ownership to the dynamic user. So systemd manages that the StateDirectory is owned by the dynamic user. More details over [here](https://noise.getoto.net/2017/10/06/dynamic-users-with-systemd/).
