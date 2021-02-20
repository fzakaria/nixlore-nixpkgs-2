From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix cross-compile support
Date: Sat, 20 Feb 2021 02:10:59 +0000
Message-ID: <105478.rc579573484@nixpkgs.nixlore.dev>
In-Reply-To: <105478.patch.0c5fa7d711ae@nixpkgs.nixlore.dev>
References: <105478@nixpkgs.nixlore.dev> <105478.patch.0c5fa7d711ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105478#discussion_r579573484
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,7 +114,8 @@ stdenv.mkDerivation {
>      then ./darwin-1.55-no-system-python.patch
>      else ./darwin-no-system-python.patch)
>    ++ optional (and (versionAtLeast version "1.70") (!versionAtLeast version "1.73")) ./cmake-paths.patch
> -  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch;
> +  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch
> +  ++ optional (stdenv.hostPlatform != stdenv.buildPlatform) ./cross.patch;

This patch doesn't apply to boost 1.75. After fixing up the patch, I was able to cross-compile to riscv64.

IMO patches should be applied unconditionally whenever possible. If they're conditional on certain architectures or setups, they can break silently after version bumps. In this case, that means a mass rebuild, so we'll want to send this through staging.
