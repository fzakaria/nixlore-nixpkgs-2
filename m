From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Mon, 12 Feb 2024 13:19:52 +0000
Message-ID: <245155.rc1486171352@nixpkgs.nixlore.dev>
In-Reply-To: <245155.rc1484725011@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.rc1484725011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1486171352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -85,9 +82,10 @@ in
> [...]
>              "@${cfg.dbhost}");
>          dbName = lib.optionalString (cfg.dbname != null) "/${cfg.dbname}";
> -        dbUrl = "${dbType}://${dbUser}${dbPass}${lib.optionalString (!isSocket) dbHost}${dbName}${lib.optionalString isSocket dbHost}";
> -      in lib.optionalString (dbPass != "") ''
> -        export DATABASE_PASSWORD="$(<"${cfg.dbpassFile}")"
> +        dbUrl = "${dbType}://${dbUser}$dbPass${lib.optionalString (!isSocket) dbHost}${dbName}${lib.optionalString isSocket dbHost}";
> +      in lib.optionalString (dbHost != "") ''
> +        export DATABASE_PASSWORD="$(${lib.getExe pkgs.jq} -r '.dbpass // ""' "${toString cfgN.secretFile}")"

I am using notify_push on the same machine and connect to postgres via unix socket 😅
