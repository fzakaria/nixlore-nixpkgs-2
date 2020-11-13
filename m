From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-controller: unbreak by restoring pygobject3 for python2
Date: Fri, 13 Nov 2020 01:07:59 +0000
Message-ID: <103650.rc522542069@nixpkgs.nixlore.dev>
In-Reply-To: <103650.patch.e2f4d626ec48@nixpkgs.nixlore.dev>
References: <103650@nixpkgs.nixlore.dev> <103650.patch.e2f4d626ec48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103650#discussion_r522542069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5074,7 +5074,10 @@ in {
>  
>    pygobject2 = callPackage ../development/python-modules/pygobject { inherit (pkgs) pkgconfig; };
>  
> -  pygobject3 = callPackage ../development/python-modules/pygobject/3.nix { inherit (pkgs) meson pkgconfig; };
> +  pygobject3 = if isPy3k then
> +    callPackage ../development/python-modules/pygobject/3.nix { inherit (pkgs) meson pkgconfig; }
> +  else
> +    callPackage ../development/python-modules/pygobject/3.36.nix { inherit (pkgs) meson pkgconfig; };

not super related to your changes, but default.nix should be the one that can be updated to the latest, the "pinned" versions should be the ones that specify a version number.
