From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: deduplicate top-level expressions
Date: Sat, 15 Jul 2023 09:54:27 +0000
Message-ID: <243607.rc1264370675@nixpkgs.nixlore.dev>
In-Reply-To: <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
References: <243607@nixpkgs.nixlore.dev> <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243607#discussion_r1264370675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15411,145 +15411,41 @@ with pkgs;
> [...]
> +          } // lib.optionalAttrs (!(atLeast "6")) {
> +            cloog = if stdenv.isDarwin
> +                    then null
> +                    else if atLeast "4.9" then cloog_0_18_0
> +                    else          /* 4.8 */    cloog;
> +          } // lib.optionalAttrs (atLeast "6" && !(atLeast "9")) {
> +            # gcc 10 is too strict to cross compile gcc <= 8
> +            stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then gcc7Stdenv else stdenv;

> when cross-compiling, gcc6,7,8 override stdenv to gcc7Stdenv    because "gcc 10 is too strict to cross compile gcc <= 8" yet this   override was not applied to any other versions of gcc which are   "<= 8".  It's also odd that gcc7Stdenv is used rather than gcc8Stdenv.
