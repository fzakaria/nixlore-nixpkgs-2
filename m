From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Wed, 16 Aug 2023 12:51:07 +0000
Message-ID: <235230.rc1295847441@nixpkgs.nixlore.dev>
In-Reply-To: <235230.rc1295333268@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev> <235230.rc1295333268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#discussion_r1295847441
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
> @@ -0,0 +1,157 @@
> [...]
> +      # We have been shipping Broadcom VC4 forks of gcc/binutils
> +      # using nonstandard triples since 4aa1ffae041bb9c65eb3067e9dbaaa70710ed100
> +      (canonicalize v) != "vc4-elf"
> +
> +      # This triple is special to GHC/Cabal/GHCJS and not recognized by autotools
> +      # See: https://gitlab.haskell.org/ghc/ghc/-/commit/6636b670233522f01d002c9b97827d00289dbf5c
> +      # https://github.com/ghcjs/ghcjs/issues/53
> +      && (canonicalize v) != "javascript-unknown-ghcjs"

If GNU config applies the following patch, we can drop the third exception:

- [config-patches: [PATCH] config.sub: add javascript-unknown-ghcjs
](https://lists.gnu.org/archive/html/config-patches/2023-08/msg00010.html)

I have confirmed that after removing the exception the testsuite fails, and then after applying the GNU config patch above it once again passes.
