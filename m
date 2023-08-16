From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Wed, 16 Aug 2023 03:07:49 +0000
Message-ID: <235230.rc1295333268@nixpkgs.nixlore.dev>
In-Reply-To: <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev> <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#discussion_r1295333268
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

The only exceptions remaining (after the fixes in this PR) are listed above, and this PR puts them all in one place so it's easy to know "where do we behave differently than `gnu-config`"?

- Fixing the first group (six cases) would be a very jarring adjustment (and massive rebuild); I'm not opposed to that but if it is to be done it should happen in a separate PR after this one.
- The `vc4-elf` case really can't be fixed, `gnu-config` rejects the triple chosen by the upstream package, so we would have to drop the package in order to agree.
- The last exception was a deliberate choice by nixpkgs (@sternenseemann).
