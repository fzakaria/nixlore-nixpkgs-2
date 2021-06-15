From: "fakedrake" <fakedrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: Build fails on GHC 8.10.*
Date: Tue, 15 Jun 2021 20:30:40 +0000
Message-ID: <97743.c861810653@nixpkgs.nixlore.dev>
In-Reply-To: <97743@nixpkgs.nixlore.dev>
References: <97743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97743#issuecomment-861810653
X-GitHub-Login: fakedrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bumped on (something very similar to?) this:
```
$ nix-shell -p haskell.packages.ghc8104.haskell-language-server
...
configureFlags: --verbose --prefix=/nix/store/ajxhjrqmd26jq4y4z113bq75gyvgbgh7-data-tree-print-0.1.0.2 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/38m6rvr71584y4gvv21rhpdaxrmn01lg-data-tree-print-0.1.0.2-doc/share/doc/data-tree-print-0.1.0.2 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/2dfap74q83z6q1kc9ha6ldl4nmqhmc9w-ncurses-6.2/lib --extra-lib-dirs=/nix/store/zi7j496snmhhaam2qwlkpm0dif0vj8i8-libffi-3.3/lib --extra-lib-dirs=/nix/store/1lj2b24v408awrfxw6xxv9spm9023lva-gmp-6.2.0/lib
Using Parsec parser
Configuring data-tree-print-0.1.0.2...
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
base >=4.8 && <4.14

builder for '/nix/store/gqlbd9i4cjwwbwc5j2qjcm3cq6yk0kwn-data-tree-print-0.1.0.2.drv' failed with exit code 1
building '/nix/store/9ifz8fsqhvfy8f82kjah596465znw699-blaze-html-0.9.1.2.drv'...
cannot build derivation '/nix/store/caxwyj1cmlvdn3xw56kgwyps605ah199-brittany-0.12.1.1.drv': 1 dependencies couldn't be built
building '/nix/store/791x22dk3mg6v975a51rqk3cazgwzxxi-fingertree-0.1.4.2.drv'...
building '/nix/store/m0r41n6a7ng5grhzgr9vin1gjhz951fg-generic-deriving-1.13.1.drv'...
building '/nix/store/8gc31q5dvgjbkmcw3sgx7wh996v6l0ms-ghc-check-0.5.0.1.drv'...
cannot build derivation '/nix/store/ijfmibbv8d6khj5qlbl657rmlc1av3rf-haskell-language-server-0.4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ijfmibbv8d6khj5qlbl657rmlc1av3rf-haskell-language-server-0.4.0.0.drv' failed
```
