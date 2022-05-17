From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Tue, 17 May 2022 16:18:01 +0000
Message-ID: <140898.rc875020788@nixpkgs.nixlore.dev>
In-Reply-To: <140898.patch.206e9ef4bccc@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev> <140898.patch.206e9ef4bccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#discussion_r875020788
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -888,8 +899,25 @@ in {
> [...]
>        services.nginx.enable = mkDefault true;
>  
> -      services.nginx.virtualHosts.${cfg.hostName} = {
> -        root = cfg.package;
> +      services.nginx.virtualHosts.${cfg.hostName} = let
> +        webroot = if cfg.config.overwriteWebroot == null then ""
> +                  else if builtins.match "/.+[^/]" cfg.config.overwriteWebroot != null then cfg.config.overwriteWebroot
> +                  else throw "nextcloud: invalid overwriteWebroot option";

IMHO this should be an `assertion`.
