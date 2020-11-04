From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Wed, 04 Nov 2020 08:05:21 +0000
Message-ID: <102559.rc517157858@nixpkgs.nixlore.dev>
In-Reply-To: <102559.patch.3e321a2d9a00@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev> <102559.patch.3e321a2d9a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#discussion_r517157858
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20428,8 +20429,12 @@ in
>    djview = libsForQt5.callPackage ../applications/graphics/djview { };
>    djview4 = pkgs.djview;
>  
> -  dmenu = callPackage ../applications/misc/dmenu { };
> -  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
> +  dmenu = callPackage ../applications/misc/dmenu {

The `dmenu` package usually has a default of `[ ./xim.patch ]` in it, you are basically removing it here.

Is this intentional?
