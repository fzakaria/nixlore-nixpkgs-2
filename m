From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Fri, 09 Feb 2024 19:42:59 +0000
Message-ID: <245155.rc1484735351@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1484735351
X-GitHub-Login: Ma27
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

While there are two alternatives to that (i.e. a password in settings - even though that's discouraged - and no password at all), I'm wondering if we should somehow point people to using that approach. That means
* writing docs
* perhaps even throwing a warning in a certain case, not sure how to implement that, though.
Ideas?
