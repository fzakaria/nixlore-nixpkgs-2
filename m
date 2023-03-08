From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghcHEAD: 9.7.20221224 -> 9.7.20230217
Date: Wed, 08 Mar 2023 04:08:29 +0000
Message-ID: <217168.rc1128954258@nixpkgs.nixlore.dev>
In-Reply-To: <217168.patch.8620735b16de@nixpkgs.nixlore.dev>
References: <217168@nixpkgs.nixlore.dev> <217168.patch.8620735b16de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217168#discussion_r1128954258
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -105,6 +105,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Calling `makeSetupHook` without passing a `name` argument is deprecated.
>  
> +- `lib.systems.examples.ghcjs` and consequently `pkgsCross.ghcjs` now use the target triplet `javascript-unknown-ghcjs` instead of `js-unknown-ghcjs`. This has been done to match an [upstream decision](https://gitlab.haskell.org/ghc/ghc/-/commit/6636b670233522f01d002c9b97827d00289dbf5c) to follow Cabal's platform naming more closely. Nixpkgs will also reject `js` as an architecture name.

Hrm, I thought `lib/systems` tracked `gnu-config` (and maybe-sometimes-LLVM).  Should we really be adding more sources of truth to the tracking-set?

Can't we just convert these tuples to Cabal-compatible format on the fly?  I call the conversion tables ["Rosetta Stones"](https://github.com/NixOS/nixpkgs/search?q=%22rosetta+stone%22&type=issues); we already have them for golang, openssl, linux, java and at least a dozen other large software environments that made up their own taxonomies instead of using autoconf's.

If upstream Cabal consciously decided to use tuples that `gnu-config` can't parse, then we should just translate our internal `gnu-config`-compatible representation into their representation at the point of use.
