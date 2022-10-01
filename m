From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Sat, 01 Oct 2022 22:02:15 +0000
Message-ID: <191618.c1264490734@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#issuecomment-1264490734
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`tasty-hspec` seems to hit a possible Cabal bug:~~
```
setupCompilerEnvironmentPhase
Build with /nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2.
unpacking sources
unpacking source archive /nix/store/7qdf9509d4qryj35n97cwrv9n43z5939-tasty-hspec-1.2.0.1.tar.gz
source root is tasty-hspec-1.2.0.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file tasty-hspec-1.2.0.1/tasty-hspec.cabal
patching sources
Replace Cabal file with edited version from mirror://hackage/tasty-hspec-1.2.0.1/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.AzzXF5C2Nn/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.AzzXF5C2Nn/Main.o )
[2 of 2] Linking Setup
configuring
configureFlags: --verbose --prefix=/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/b5w8r3bc5vwmk4kx5jqfjhd20visrcbz-tasty-hspec-1.2.0.1-doc/share/doc/tasty-hspec-1.2.0.1 --with-gcc=gcc --package-db=/build/tmp.AzzXF5C2Nn/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --ghc-options=-haddock --extra-lib-dirs=/nix/store/fw7wl6m3jc2zcrj5zq794xcpb281dnh5-ncurses-6.3-p20220507/lib --extra-lib-dirs=/nix/store/3cac527kk6fsgvxgf1x7v0r1mg2j42ng-libffi-3.4.2/lib --extra-lib-dirs=/nix/store/gdrxvhnf6zh41r861a86zvcv0w0cy0rp-gmp-with-cxx-6.2.1/lib --extra-lib-dirs=/nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2/lib
Using Parsec parser
Configuring tasty-hspec-1.2.0.1...
Dependency QuickCheck >=2.7 && <2.15: using QuickCheck-2.14.2
Dependency base >=4.9 && <4.18: using base-4.17.0.0
Dependency hspec >=2.5 && <2.11: using hspec-2.10.6
Dependency hspec-core >=2.5 && <2.11: using hspec-core-2.10.6
Dependency tasty >=0.8 && <0.13 || >=1.0 && <1.5: using tasty-1.4.2.3
Dependency tasty-quickcheck >=0.3 && <0.9 || >=0.9.1 && <0.11: using
tasty-quickcheck-0.10.2
Dependency tasty-smallcheck >=0.1 && <0.9: using tasty-smallcheck-0.8.2
Source component graph: component lib
Configured component graph:
    component tasty-hspec-1.2.0.1-EYPyYWfgkHoGHjMrUz3frm
        include QuickCheck-2.14.2-3tClwZe1MDbLIlIgpxfKkC
        include base-4.17.0.0
        include hspec-2.10.6-Fl3P4tqYSgk4Pft4nVrVI4
        include hspec-core-2.10.6-93d1KMsgtAZL9XXcrjnZoK
        include tasty-1.4.2.3-KylMI6VfqDu6zatv8M3Rf4
        include tasty-quickcheck-0.10.2-5d6Mmyqw94Q2ygyHB68mwL
        include tasty-smallcheck-0.8.2-LOkXEKlXvkjGHGbsJBa02w
Linked component graph:
    unit tasty-hspec-1.2.0.1-EYPyYWfgkHoGHjMrUz3frm
        include QuickCheck-2.14.2-3tClwZe1MDbLIlIgpxfKkC
        include base-4.17.0.0
        include hspec-2.10.6-Fl3P4tqYSgk4Pft4nVrVI4
        include hspec-core-2.10.6-93d1KMsgtAZL9XXcrjnZoK
        include tasty-1.4.2.3-KylMI6VfqDu6zatv8M3Rf4
        include tasty-quickcheck-0.10.2-5d6Mmyqw94Q2ygyHB68mwL
        include tasty-smallcheck-0.8.2-LOkXEKlXvkjGHGbsJBa02w
        Test.Tasty.Hspec=tasty-hspec-1.2.0.1-EYPyYWfgkHoGHjMrUz3frm:Test.Tasty.Hspec
Ready component graph:
    definite tasty-hspec-1.2.0.1-EYPyYWfgkHoGHjMrUz3frm
        depends QuickCheck-2.14.2-3tClwZe1MDbLIlIgpxfKkC
        depends base-4.17.0.0
        depends hspec-2.10.6-Fl3P4tqYSgk4Pft4nVrVI4
        depends hspec-core-2.10.6-93d1KMsgtAZL9XXcrjnZoK
        depends tasty-1.4.2.3-KylMI6VfqDu6zatv8M3Rf4
        depends tasty-quickcheck-0.10.2-5d6Mmyqw94Q2ygyHB68mwL
        depends tasty-smallcheck-0.8.2-LOkXEKlXvkjGHGbsJBa02w
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package hspec (hspec-2.10.6-Fl3P4tqYSgk4Pft4nVrVI4) requires hspec-core-2.10.6-1YaOpTrOnZw95xaaCyezQr
      package tasty-hspec (tasty-hspec-1.2.0.1) requires hspec-core-2.10.6-93d1KMsgtAZL9XXcrjnZoK
Using Cabal-3.8.1.0 compiled by ghc-9.4
Using compiler: ghc-9.4.2
Using install prefix:
/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1
Executables installed in:
/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1/bin
Libraries installed in:
/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1/lib/ghc-9.4.2/x86_64-linux-ghc-9.4.2/tasty-hspec-1.2.0.1-EYPyYWfgkHoGHjMrUz3frm
Dynamic Libraries installed in:
/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1/lib/ghc-9.4.2/x86_64-linux-ghc-9.4.2
Private executables installed in:
/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1/libexec/x86_64-linux-ghc-9.4.2/tasty-hspec-1.2.0.1
Data files installed in:
/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1/share/x86_64-linux-ghc-9.4.2/tasty-hspec-1.2.0.1
Documentation installed in:
/nix/store/b5w8r3bc5vwmk4kx5jqfjhd20visrcbz-tasty-hspec-1.2.0.1-doc/share/doc/tasty-hspec-1.2.0.1
Configuration files installed in:
/nix/store/kv1cjssrvgli5ks2ym8rgghal588ba82-tasty-hspec-1.2.0.1/etc
No alex found
Using ar found on system at:
/nix/store/mx37gfqvx3kh8icib3k9jhvw8pv66ryv-binutils-2.39/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 11.3.0 given by user at:
/nix/store/j061mvdxw70xz20r2r0lr5lk0rcsjf9i-gcc-wrapper-11.3.0/bin/gcc
Using ghc version 9.4.2 found on system at:
/nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2/bin/ghc
Using ghc-pkg version 9.4.2 found on system at:
/nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2/bin/ghc-pkg-9.4.2
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.27.0 found on system at:
/nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2/bin/haddock-ghc-9.4.2
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.68 found on system at:
/nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2/bin/hpc
Using hsc2hs version 0.68.8 found on system at:
/nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/9br4bs74rvsl039lpq65lxqq6v59vmyc-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/hk75004j435l09ij4gawlkzg4wfs839w-binutils-wrapper-2.39/bin/ld.gold
No pkg-config found
Using runghc version 9.4.2 found on system at:
/nix/store/8bd87w5v9y7n9b7g3pkzsv344l4zvjwd-ghc-9.4.2/bin/runghc-9.4.2
Using strip version 2.39 found on system at:
/nix/store/j061mvdxw70xz20r2r0lr5lk0rcsjf9i-gcc-wrapper-11.3.0/bin/strip
Using tar found on system at:
/nix/store/gb4zp7iygbkr3bqfv9p38q3ci04m4m5s-gnutar-1.34/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
```
The additional `hspec-core-2.10.6-1YaOpTrOnZw95xaaCyezQr` it complains about doesn't seem to actually exist.
