From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: check for package exclusions by name for default program modules
Date: Sat, 05 Aug 2023 00:27:22 +0000
Message-ID: <247036.rc1284923100@nixpkgs.nixlore.dev>
In-Reply-To: <247036.rc1284072685@nixpkgs.nixlore.dev>
References: <247036@nixpkgs.nixlore.dev> <247036.rc1284072685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247036#discussion_r1284923100
X-GitHub-Login: lilyball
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

Searching for `excludePackages` in the desktop-managers folder, the only other file that has something equivalent to this is cinnamon. I just updated the PR to apply the same fix to that too.
