From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Wed, 14 Jul 2021 02:20:24 +0000
Message-ID: <129606.c879533980@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-879533980
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [[:penguin::x:]](https://hydra.nixos.org/build/147728188) [pkgsMusl.haskell.compiler.integer-simple](https://hydra.nixos.org/eval/1685837?filter=pkgsMusl.haskell.compiler.integer-simple.ghc8104)

```
[293 of 293] Compiling Main             ( utils/ghc-cabal/Main.hs, bootstrapping/Main.o )
Linking utils/ghc-cabal/dist/build/tmp/ghc-cabal ...
/nix/store/8i49006sm0m9d0kri4i4hg7yndn1646b-binutils-2.35.1/bin/ld: cannot find -lgmp
```

I think that is because of this:

https://github.com/NixOS/nixpkgs/blob/6e10550c38ae245a2d4f3ed8a62ea62336c94948/pkgs/development/compilers/ghc/8.10.2-binary.nix#L146-L157

I believe what's happening here is that the GHC HQ bindist accidentally depends on `gmp` instead of using, as written on the website / download page, `integer-simple`.

As a result, when the `ghc8102Binary` compiler tries to compile Cabal at the very beginning of the `pkgsMusl.haskell.compiler.integer-simple.ghc8104` build, linking the `ghc-cabal` executable fails, because `-lgmp` needs to be available for that link to work.

Possible solutions to that:

1. Wait until GHC HQ fixes that problem, releasing a musl bindist that's actually using `integer-gmp`.
2. Add `gmp` to the build environment, and check whether it's only needed for `ghc-cabal`, and whether the `ghc` and other binaries like `cabal-install` produced by that build still do not link against `gmp`.

Obviously 2 would be better, and likely entirely correct. It's acceptable to need `gmp` in the bootstrapping process of a non-`gmp` compiler.

The bigger question is: Why does it work for non-musl?

I believe it doesn't; @cdepillabout your listing above shows green checkmarks in

> [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/147729280) [[:apple::heavy_check_mark:]](https://hydra.nixos.org/build/147741599) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/147740530) [haskell.compiler.integer-simple](https://hydra.nixos.org/eval/1685837?filter=haskell.compiler.integer-simple.ghc8104)

but clicking the links, they are actually all failing with the same `-lgmp` error, e.g. https://hydra.nixos.org/eval/1685837?filter=haskell.compiler.integer-simple.ghc8104

Did these builds actually work in the past?
