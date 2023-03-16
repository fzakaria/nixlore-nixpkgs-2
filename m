From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 16 Mar 2023 00:08:48 +0000
Message-ID: <206179.rc1137905968@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1051490397@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1051490397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1137905968
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -303,6 +289,46 @@ in
> [...]
> +                type = types.str;
> +                default = "localhost";
> +                description = lib.mdDoc "Domain name of your server.";
> +              };
> +
> +              ROOT_URL = mkOption {
> +                type = types.str;
> +                default = "http://${cfg.settings.server.DOMAIN}:${toString cfg.settings.server.HTTP_PORT}/";

It doesn't but it's already an improvement to the previous default that was the constant `http://localhost:3000/`.  
I think handling all cases is too complex to do here, was just trying to make it slightly more useful by default. I can revert it to the constant if you think it's better to not have any attempt to make it dynamic if it's not perfect.
