From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Thu, 22 Dec 2022 11:24:47 +0000
Message-ID: <206707.rc1055362563@nixpkgs.nixlore.dev>
In-Reply-To: <206707.rc1054442013@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev> <206707.rc1054442013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1055362563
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

Did what you suggested. It was not as confusing as I thought initially, so should be fine.
