From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.{or,four}molu: Disable `fixity-th` flag
Date: Fri, 18 Nov 2022 05:54:33 +0000
Message-ID: <201692.c1319581714@nixpkgs.nixlore.dev>
In-Reply-To: <201692@nixpkgs.nixlore.dev>
References: <201692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201692#issuecomment-1319581714
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the problem on `haskell-updates` that was causing ofborg to fail to evaluate in 84b4f550bdf and da038b4146f.

I then cherry-picked the commit from this PR onto `haskell-updates` (which is currently https://github.com/NixOS/nixpkgs/pull/200740) and tried building ormolu and fourmolu, but ormolu failed to build:
```
$ nix-build -A haskell.packages.ghc94.ormolu
this derivation will be built:
  /nix/store/37gzsldi1rvwm84yqkcdgmb8hm0s4pb1-ormolu-0.3.1.0.drv
building '/nix/store/37gzsldi1rvwm84yqkcdgmb8hm0s4pb1-ormolu-0.3.1.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/l135f94dksp8fwy415s932dxxsalv58q-ghc-9.4.2.
unpacking sources
unpacking source archive /nix/store/s8bc9jssxiirp0ymp02maf12g9fq7k6h-ormolu-0.3.1.0.tar.gz
source root is ormolu-0.3.1.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file ormolu-0.3.1.0/tests/Spec.hs
patching sources
Replace Cabal file with edited version from mirror://hackage/ormolu-0.3.1.0/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.pWURfhkERR/setup-package.conf.d -j8 +RTS -A64M -RTS -threaded -rtsopts
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.pWURfhkERR/Main.o )
[2 of 2] Linking Setup
configuring
configureFlags: --verbose --prefix=/nix/store/qcnqqs34x8xqq14cp6bfm4l567cad8wv-ormolu-0.3.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/l7mxhg2mzqnd96ai6g0x0prpf33a5ahr-ormolu-0.3.1.0-doc/share/doc/ormolu-0.3.1.0 --with-gcc=gcc --package-db=/build/tmp.pWURfhkERR/package.conf.d --ghc-options=-j8 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --bindir=/nix/store/apnr3wgcv78fdzcjqh4f6l16wwqa5fgp-ormolu-0.3.1.0-bin/bin --ghc-options=-haddock -f-fixity-th --extra-lib-dirs=/nix/store/1i5ah27gxx3a3fyjyydfwwzqq8ni33i8-ncurses-6.3-p20220507/lib --extra-lib-dirs=/nix/store/xghl0l2f6byzqvy06ana2y4isqwa7blw-libffi-3.4.4/lib --extra-lib-dirs=/nix/store/ijz81p08bp812q2bvv77lz9qpfzncibd-gmp-with-cxx-6.2.1/lib --extra-lib-dirs=/nix/store/l135f94dksp8fwy415s932dxxsalv58q-ghc-9.4.2/lib
Using Parsec parser
Configuring ormolu-0.3.1.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
Cabal >=3.4 && <3.5,
ghc-lib-parser >=9.0 && <9.1,
text >=0.2 && <1.3

error: builder for '/nix/store/37gzsldi1rvwm84yqkcdgmb8hm0s4pb1-ormolu-0.3.1.0.drv' failed with exit code 1
```
`fourmolu` built fine.

I'm happy with merging this in, but just want to make sure that the intent of this PR wasn't that both ghc94 fourmolu and ormolu build.  I'm guessing this is true from

> Note that the actual builds I tested were internal ones that had additional fixes not yet upstreamed into nixpkgs. This is just one of a few fixes we still need to upstream.

but just wanted to make sure.
