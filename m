From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 17 Aug 2023 12:19:14 +0000
Message-ID: <243619.rc1297138618@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288278266@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288278266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1297138618
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -226,6 +226,12 @@ stdenv.mkDerivation (rec {
> [...]
>        extraPrefix = "libraries/Cabal/Cabal/";
>      })
> +
> +    # We need to be able to set AR_STAGE0 and LD_STAGE0 when cross-compiling
> +    (fetchpatch {
> +      url = "https://gitlab.haskell.org/ghc/ghc/-/commit/8f7dd5710b80906ea7a3e15b7bb56a883a49fed8.patch";
> +      hash = "sha256-C636Nq2U8YOG/av7XQmG3L1rU0bmC9/7m7Hty5pm5+s=";
> +    })

> because that patch patches `configure`, not `configure.ac`, and `8.10.7` uses `autoreconfHook` (but `8.8.4` doesn't).

Note that the copy-paste-tweak style that our GHC expression uses makes these kinds of footguns inevitable.  You have to stare at the code for a long time to realize when somebody did something six times but the seventh time they did it differently.

@sternenseemann you guys really should consider doing something like this to the GHC expression:

- https://github.com/NixOS/nixpkgs/pull/249707

...otherwise it's way too easy for bugs to slip in during all-versions refactorings like this PR.
