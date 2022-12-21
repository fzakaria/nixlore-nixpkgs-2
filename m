From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Wed, 21 Dec 2022 14:20:35 +0000
Message-ID: <206707.rc1054442013@nixpkgs.nixlore.dev>
In-Reply-To: <206707.patch.8df751645014@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev> <206707.patch.8df751645014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1054442013
X-GitHub-Login: bjornfor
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

(I don't know a lot about retroarch or its Nix expression, so please excuse/ignore anything dumb I might say.)

What else is retroarchBare used for? I get the feeling that withAssets/withCoreInfo should default to false, to match upstream for retroarchBare and then have non-bare versions be wrapped with assets etc. as `retroarch` or `retroarch-full` attributes?
