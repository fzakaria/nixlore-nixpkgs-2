From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Wed, 18 Aug 2021 22:28:24 +0000
Message-ID: <96910.rc691646825@nixpkgs.nixlore.dev>
In-Reply-To: <96910.patch.0e3ae1c4aee2@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev> <96910.patch.0e3ae1c4aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#discussion_r691646825
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -168,7 +191,7 @@ let
>  
>            name = mkOption {
>              type = types.str;
> -            default = "wordpress";
> +            default = if lib.versionAtLeast config.system.stateVersion "21.11" then "wordpress-${name}" else "wordpress";

Maybe I should change this to
```suggestion
            default = if lib.versionAtLeast config.system.stateVersion "21.11" then "wordpress-${replaceStrings [ "." ] [ "_" ] name}" else "wordpress";
```
