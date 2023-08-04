From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: check for package exclusions by name for default program modules
Date: Fri, 04 Aug 2023 07:18:44 +0000
Message-ID: <247036.rc1284072157@nixpkgs.nixlore.dev>
In-Reply-To: <247036.patch.8e1ad9ba9270@nixpkgs.nixlore.dev>
References: <247036@nixpkgs.nixlore.dev> <247036.patch.8e1ad9ba9270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247036#discussion_r1284072157
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -59,7 +59,7 @@ let
>      enableGnomePanel = true;
>    } ++ cfg.flashback.customSessions;
>  
> -  notExcluded = pkg: mkDefault (!(lib.elem pkg config.environment.gnome.excludePackages));
> +  notExcluded = pkg: mkDefault (!(lib.elem (lib.getName pkg) (map lib.getName config.environment.gnome.excludePackages)));

getName is too much magic for my taste. (Yuck parseDrvName.) Maybe just uwe the pname attribute?
