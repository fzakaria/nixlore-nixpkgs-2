From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Wed, 21 Dec 2022 18:39:47 +0000
Message-ID: <206707.rc1054709051@nixpkgs.nixlore.dev>
In-Reply-To: <206707.rc1054442013@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev> <206707.rc1054442013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1054709051
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2199,7 +2199,11 @@ with pkgs;
> [...]
>    libretro = recurseIntoAttrs
>      (callPackage ../applications/emulators/retroarch/cores.nix {
> -      retroarch = retroarchBare;
> +      retroarch = retroarchBare.override {
> +        # Avoid core rebuilds in case of bumps in either assets or core info files
> +        withAssets = false;
> +        withCoreInfo = false;
> +      };

I thought about this, but this would make everything much more confusing so for now this is the best solution. Will probably need another refactor to fix this in the proper way.
