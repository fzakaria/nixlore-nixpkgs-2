From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport release-23.05] Add packages
Date: Fri, 02 Jun 2023 20:26:18 +0000
Message-ID: <235645.rc1214805342@nixpkgs.nixlore.dev>
In-Reply-To: <235645.r1458432888@nixpkgs.nixlore.dev>
References: <235645@nixpkgs.nixlore.dev> <235645.r1458432888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235645#discussion_r1214805342
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -259,6 +259,14 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>  
>    gnome-packagekit = callPackage ./misc/gnome-packagekit { };
> +
> +  #### Wallpapers -- 3rd party wallpapers that specifically use Gnome's XML format.
> +  
> +  wallpaper-lakeside = callPackage ./artwork/lakeside { };
> +
> +  wallpaper-firewatch = callPackage ./artwork/firewatch { };

Please do not add more new packages to `gnome` namespace, we are slowly dissolving it. Put them in `pkgs/top-level/all-packages.nix`.
