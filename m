From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hum: broken -> unbroken
Date: Mon, 01 Feb 2021 13:22:06 +0000
Message-ID: <111538.c770852748@nixpkgs.nixlore.dev>
In-Reply-To: <111538@nixpkgs.nixlore.dev>
References: <111538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111538#issuecomment-770852748
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build `hum` on this commit appears to not work because of a dependency:

```console
$ nix-build -A haskellPackages.hum
these derivations will be built:
  /nix/store/zfjx2nr4m8fhzcrsxzflpp6bjl8lpqdv-hum-0.2.0.0.drv
building '/nix/store/zfjx2nr4m8fhzcrsxzflpp6bjl8lpqdv-hum-0.2.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/hqy95jvfksyk3sr77ky6m06ddy99iszz-ghc-8.10.3.
unpacking sources
unpacking source archive /nix/store/wmsy9j77b3yisngkq5df5f69x68amm15-hum-0.2.0.0.tar.gz
source root is hum-0.2.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file hum-0.2.0.0/test/MyLibTest.hs
patching sources
Replace Cabal file with edited version from mirror://hackage/hum-0.2.0.0/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j8 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/40axafsl12wxf5730x6qs1p3kx485y2m-hum-0.2.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/06kx1ldc8giszz5qq13pw8zx1jdj4p6q-hum-0.2.0.0-doc/share/doc/hum-0.2.0.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j8 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/bhgwgvcis0cnx32i2fgxx1nxxbxwsckw-ncurses-6.2/lib --extra-lib-dirs=/nix/store/z1kwafc0yf8jzhmm8f0j72nc196jl1sq-libffi-3.3/lib --extra-lib-dirs=/nix/store/fpp0yqcr5il5jaax434kcj5y3qfgwg1l-gmp-6.2.1/lib
Using Parsec parser
Configuring hum-0.2.0.0...
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
brick ==0.58.*

builder for '/nix/store/zfjx2nr4m8fhzcrsxzflpp6bjl8lpqdv-hum-0.2.0.0.drv' failed with exit code 1
error: build of '/nix/store/zfjx2nr4m8fhzcrsxzflpp6bjl8lpqdv-hum-0.2.0.0.drv' failed
```
