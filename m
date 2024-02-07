From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Wed, 07 Feb 2024 09:23:38 +0000
Message-ID: <245155.rc1481159777@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1481159777
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -899,8 +874,8 @@ in {
>              mkExport = { arg, value }: "export ${arg}=${value}";
>              dbpass = {
>                arg = "DBPASS";
> -              value = if c.dbpassFile != null
> -                then ''"$(<"${toString c.dbpassFile}")"''
> +              value = if cfg.secretFile != null
> +                then ''"$(${lib.getExe pkgs.jq} -r '.dbpass' "${toString cfg.secretFile}")"''

This will cause problems when `secretFile` is used but doesn't contain a `dbpass` since `jq ".doesNotExist"` will return the literal string `null`. Setting a default string as a fallback should fix this.

```suggestion
              value = if cfg.secretFile != null
                then ''"$(${lib.getExe pkgs.jq} -r '.dbpass // \"\"' "${toString cfg.secretFile}")"''
```
