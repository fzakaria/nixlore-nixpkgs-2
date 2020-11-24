From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Tue, 24 Nov 2020 17:33:41 +0000
Message-ID: <102559.rc529756229@nixpkgs.nixlore.dev>
In-Reply-To: <102559.patch.3e321a2d9a00@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev> <102559.patch.3e321a2d9a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#discussion_r529756229
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20651,8 +20652,10 @@ in
>    djview = libsForQt5.callPackage ../applications/graphics/djview { };
>    djview4 = pkgs.djview;
>  
> -  dmenu = callPackage ../applications/misc/dmenu { };
> -  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
> +  dmenu = callPackage ../applications/misc/dmenu {
> +    patches = config.dmenu.patches or [ ../applications/misc/dmenu/xim.patch ];

The `xim` patch became obsolete. Thus, you should change this to an empty list.
