From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Wed, 04 Nov 2020 08:15:40 +0000
Message-ID: <102559.rc517162958@nixpkgs.nixlore.dev>
In-Reply-To: <102559.rc517158971@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev> <102559.rc517158971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#discussion_r517162958
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20428,8 +20429,12 @@ in
> [...]
>    djview4 = pkgs.djview;
>  
> -  dmenu = callPackage ../applications/misc/dmenu { };
> -  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
> +  dmenu = callPackage ../applications/misc/dmenu {
> +    patches = config.dmenu.patches or [];
> +  };
> +  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix {

Just see it in the error of the GitHub action...

It does indeed not evaluate because of this:

https://gist.github.com/GrahamcOfBorg/0f56c0ebd42091febfe5410583975bf6#file-output-path-comparison-L9
