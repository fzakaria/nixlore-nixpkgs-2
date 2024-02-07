From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Wed, 07 Feb 2024 09:25:04 +0000
Message-ID: <245155.rc1481162800@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.bdc9b4bbf3e5@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.bdc9b4bbf3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1481162800
X-GitHub-Login: e1mo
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
> +        export DATABASE_PASSWORD="$(${lib.getExe pkgs.jq} -r '.dbpass' "${toString cfgN.secretFile}")"

```suggestion
        export DATABASE_PASSWORD="$(${lib.getExe pkgs.jq} -r '.dbpass // \"\"' "${toString cfgN.secretFile}")"
```
