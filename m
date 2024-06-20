From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Thu, 20 Jun 2024 12:45:57 +0000
Message-ID: <245155.rc1647518776@nixpkgs.nixlore.dev>
In-Reply-To: <245155.rc1484735351@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.rc1484735351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1647518776
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -899,8 +890,8 @@ in {
>              mkExport = { arg, value }: "export ${arg}=${value}";
>              dbpass = {
>                arg = "DBPASS";
> -              value = if c.dbpassFile != null
> -                then ''"$(<"${toString c.dbpassFile}")"''
> +              value = if cfg.secretFile != null
> +                then ''"$(${lib.getExe pkgs.jq} -r '.dbpass // ""' "${toString cfg.secretFile}")"''

So dbpass shoul be only added to the secrets option right? I could add a note to the documentation and maybe add a warning if dbpass is specified inside settings option?
