From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Wed, 08 Sep 2021 05:39:07 +0000
Message-ID: <137066.rc704062515@nixpkgs.nixlore.dev>
In-Reply-To: <137066.patch.feac31b1f05b@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev> <137066.patch.feac31b1f05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#discussion_r704062515
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -156,6 +156,10 @@ stdenv.mkDerivation (rec {
>      # upstream patch. Don't forget to check backport status of the upstream patch
>      # when adding new GHC releases in nixpkgs.
>      ./respect-ar-path.patch
> +
> +    # In order to build ghcjs packages, the Cabal of the ghc used for the ghcjs
> +    # needs to be patched. Ref https://github.com/haskell/cabal/pull/7575
> +    ./cabal-ghcjs-support.patch

Is it possible to `fetchpatch` one of the commits from this PR (or possibly all commits from this PR) instead of adding this patch to nixpkgs?

In general, we try not to add raw .patch files to nixpkgs if we can avoid it.
