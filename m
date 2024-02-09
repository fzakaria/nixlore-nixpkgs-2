From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Fri, 09 Feb 2024 19:30:58 +0000
Message-ID: <245155.rc1484725011@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.bdc9b4bbf3e5@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.bdc9b4bbf3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1484725011
X-GitHub-Login: Ma27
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

If we read from Nextcloud's secret file, there are a few things to consider:
* can this service even read from that file?
* I assume that the options above are redefined to allow deploying this to a different machine, but using the secretFile here again kinda defeats this purpose. OTOH there's `cfgN` re-using Nextcloud settings, but then duplicating some options here doesn't make much sense.

anyways, I'd like to defer to @SuperSandro2000 for that, I'm neither a maintainer nor a user of this module.
