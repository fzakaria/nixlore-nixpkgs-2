From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hocker marked as broken
Date: Fri, 21 Aug 2020 14:23:38 +0000
Message-ID: <95517.c678317336@nixpkgs.nixlore.dev>
In-Reply-To: <95517@nixpkgs.nixlore.dev>
References: <95517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95517#issuecomment-678317336
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still seems to be broken (or regressed again)?

This was on 734062ae56566085161f0b40772ffbd84b09c50f (current `haskell-updates` branch)
```
❯ nix-build -A haskellPackages.hocker
these derivations will be built:
  /nix/store/6q08zlbp50acj4x0a6wvd1w65gspgzcx-http-types-0.12.3.drv
  /nix/store/b1chp9ridkfnh2fd1gw40b93wly382w2-http-client-0.6.4.1.drv
  /nix/store/g9px1rr68rn3b55yhm0z9kw6f8fnvdv9-authenticate-oauth-1.6.0.1.drv
  /nix/store/z20igri0vxyc5g5v1kr68xdkrg36b22a-http-client-tls-0.3.5.3.drv
  /nix/store/pj980pn266xdjrhlvrxm3ww372m5gdwx-wreq-0.5.3.2.drv
  /nix/store/m3nrvchj8brq11f8clpyylky6wmlmqjv-tasty-hspec-1.1.5.1.drv
  /nix/store/g7zpmkgcf2hq9by5zif8c85gismv8d8v-tasty-discover-4.2.1.drv
  /nix/store/ws5pqgdyxrhklwyfgq2rj6758sp3ydy3-hnix-store-core-0.2.0.0.drv
  /nix/store/r731biyf60kfcdkc6xd8al5xz1wb15z8-hnix-0.9.1.drv
  /nix/store/807m6kpj7f9r5is28iqsilq4n87ra518-hocker-1.0.6.drv
building '/nix/store/6q08zlbp50acj4x0a6wvd1w65gspgzcx-http-types-0.12.3.drv'...
building '/nix/store/m3nrvchj8brq11f8clpyylky6wmlmqjv-tasty-hspec-1.1.5.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4.
setupCompilerEnvironmentPhase
Build with /nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4.
unpacking sources
unpacking source archive /nix/store/4nv2if883n16ra6k1mrngin5ng1krrd5-tasty-hspec-1.1.5.1.tar.gz
source root is tasty-hspec-1.1.5.1
patching sources
Replace Cabal file with edited version from mirror://hackage/tasty-hspec-1.1.5.1/revision/6.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j16 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
unpacking sources
unpacking source archive /nix/store/is9aym0g1nkzq84w0pr06mmwjk6kh65q-http-types-0.12.3.tar.gz
source root is http-types-0.12.3
setting SOURCE_DATE_EPOCH to timestamp 1551008004 of file http-types-0.12.3/test/Spec.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j16 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/071rzr2ll9q3q4nk2p0vqkpx97xnhc22-tasty-hspec-1.1.5.1-doc/share/doc/tasty-hspec-1.1.5.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j16 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2kyldk2s42n5z2ijjj1v5ns78n9wzr3-ncurses-6.2/lib --extra-lib-dirs=/nix/store/j10bd2d07crrnnpx0d9x2xbp3z4m86ql-libffi-3.3/lib --extra-lib-dirs=/nix/store/wz036jl93ix2y9ky0n31v1h60ffafafc-gmp-6.2.0/lib
configuring
configureFlags: --verbose --prefix=/nix/store/ckd9dbnrijlkf8n60ppf6nwgl6ylxq6w-http-types-0.12.3 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/7q5nbzzj510qcgh7659sb1p11g93yl2v-http-types-0.12.3-doc/share/doc/http-types-0.12.3 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j16 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2kyldk2s42n5z2ijjj1v5ns78n9wzr3-ncurses-6.2/lib --extra-lib-dirs=/nix/store/j10bd2d07crrnnpx0d9x2xbp3z4m86ql-libffi-3.3/lib --extra-lib-dirs=/nix/store/wz036jl93ix2y9ky0n31v1h60ffafafc-gmp-6.2.0/lib --extra-lib-dirs=/nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4/lib
Using Parsec parser
Configuring tasty-hspec-1.1.5.1...
Dependency QuickCheck >=2.7 && <2.15: using QuickCheck-2.14.1
Dependency base >=4.9 && <4.15: using base-4.13.0.0
Dependency hspec >=2 && <2.8: using hspec-2.7.2
Dependency hspec-core >=2 && <2.8: using hspec-core-2.7.2
Dependency tasty >=0.8 && <0.13 || >=1.0 && <1.4: using tasty-1.2.3
Dependency tasty-quickcheck >=0.3 && <0.9 || >=0.9.1 && <0.11: using
tasty-quickcheck-0.10.1.1
Dependency tasty-smallcheck >=0.1 && <0.9: using tasty-smallcheck-0.8.1
Using Parsec parser
Configuring http-types-0.12.3...
Dependency array >=0.2 && <0.6: using array-0.5.4.0
Dependency base ==4.*: using base-4.13.0.0
Dependency bytestring >=0.10.4.0 && <1.0: using bytestring-0.10.10.1
Dependency case-insensitive >=0.2 && <1.3: using case-insensitive-1.2.1.0
Dependency text >=0.11.0.2: using text-1.2.4.0
Dependency QuickCheck -any: using QuickCheck-2.14.1
Dependency base -any: using base-4.13.0.0
Dependency bytestring -any: using bytestring-0.10.10.1
Dependency hspec >=1.3: using hspec-2.7.2
Dependency http-types -any: using http-types-0.12.3
Dependency quickcheck-instances -any: using quickcheck-instances-0.3.23
Dependency text -any: using text-1.2.4.0
Dependency base -any: using base-4.13.0.0
Dependency doctest >=0.9.3: using doctest-0.16.3
Source component graph: component lib
Configured component graph:
    component tasty-hspec-1.1.5.1-F24fMx0MJT04Dl5zMJiWwx
        include QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU
        include base-4.13.0.0
        include hspec-2.7.2-2aLs4rHSCJtHomQZgvvk4r
        include hspec-core-2.7.2-LhE0T0M6VNIDLfPtTyhrGh
        include tasty-1.2.3-VxxHY3xBBj8vuAnhLDhKS
        include tasty-quickcheck-0.10.1.1-7sg1kxew5RaKmdV6mnV282
        include tasty-smallcheck-0.8.1-9IqfZa1I11EIQdmadXG3vr
Linked component graph:
    unit tasty-hspec-1.1.5.1-F24fMx0MJT04Dl5zMJiWwx
        include QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU
        include base-4.13.0.0
        include hspec-2.7.2-2aLs4rHSCJtHomQZgvvk4r
        include hspec-core-2.7.2-LhE0T0M6VNIDLfPtTyhrGh
        include tasty-1.2.3-VxxHY3xBBj8vuAnhLDhKS
        include tasty-quickcheck-0.10.1.1-7sg1kxew5RaKmdV6mnV282
        include tasty-smallcheck-0.8.1-9IqfZa1I11EIQdmadXG3vr
        Test.Tasty.Hspec=tasty-hspec-1.1.5.1-F24fMx0MJT04Dl5zMJiWwx:Test.Tasty.Hspec
Ready component graph:
    definite tasty-hspec-1.1.5.1-F24fMx0MJT04Dl5zMJiWwx
        depends QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU
        depends base-4.13.0.0
        depends hspec-2.7.2-2aLs4rHSCJtHomQZgvvk4r
        depends hspec-core-2.7.2-LhE0T0M6VNIDLfPtTyhrGh
        depends tasty-1.2.3-VxxHY3xBBj8vuAnhLDhKS
        depends tasty-quickcheck-0.10.1.1-7sg1kxew5RaKmdV6mnV282
        depends tasty-smallcheck-0.8.1-9IqfZa1I11EIQdmadXG3vr
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package tasty-quickcheck (tasty-quickcheck-0.10.1.1-7sg1kxew5RaKmdV6mnV282) requires QuickCheck-2.13.2-4wWbKcyoHya6ofaj2IHJWD
      package tasty-hspec (tasty-hspec-1.1.5.1) requires QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU
      package quickcheck-io (quickcheck-io-0.2.0-81DPVGqj5t9DQQdVCJEllB) requires QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU
      package hspec-core (hspec-core-2.7.2-LhE0T0M6VNIDLfPtTyhrGh) requires QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU
      package hspec (hspec-2.7.2-2aLs4rHSCJtHomQZgvvk4r) requires QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU
      package QuickCheck (QuickCheck-2.13.2-4wWbKcyoHya6ofaj2IHJWD) requires splitmix-0.0.5-j9K9krpGkdGhQ6Sn7hT5L
      package QuickCheck (QuickCheck-2.14.1-LIcH2ULZcKeCyKYrLYDxwU) requires splitmix-0.1.0.1-4hG2QlABJ407A0FKo1ptt
Using Cabal-3.0.1.0 compiled by ghc-8.8
Using compiler: ghc-8.8.4
Using install prefix:
/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1
Executables installed in:
/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1/bin
Libraries installed in:
/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4/tasty-hspec-1.1.5.1-F24fMx0MJT04Dl5zMJiWwx
Dynamic Libraries installed in:
/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4
Private executables installed in:
/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1/libexec/x86_64-linux-ghc-8.8.4/tasty-hspec-1.1.5.1
Data files installed in:
/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1/share/x86_64-linux-ghc-8.8.4/tasty-hspec-1.1.5.1
Documentation installed in:
/nix/store/071rzr2ll9q3q4nk2p0vqkpx97xnhc22-tasty-hspec-1.1.5.1-doc/share/doc/tasty-hspec-1.1.5.1
Configuration files installed in:
/nix/store/5p2m80jc7gc897d1imizba1r6v2gdbpb-tasty-hspec-1.1.5.1/etc
No alex found
Using ar found on system at:
/nix/store/1ar9gcmvikdk1wij0cw4fnwvl5i07ag1-binutils-2.31.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 9.3.0 given by user at:
/nix/store/2zrp7866az7z1wbpqgdal5a5h5z5qawa-gcc-wrapper-9.3.0/bin/gcc
Using ghc version 8.8.4 found on system at:
/nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4/bin/ghc
Using ghc-pkg version 8.8.4 found on system at:
/nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.23.0 found on system at:
/nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4/bin/hpc
Using hsc2hs version 0.68.7 found on system at:
/nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/j8fiw6yd961i7pn7gpcyjmfi8hk1g111-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/yi7jnpnh588bq8bpf0gxigzzw1qk5dqj-binutils-wrapper-2.31.1/bin/ld.gold
No pkg-config found
Using runghc version 8.8.4 found on system at:
/nix/store/1w9ym330bml2ss6wk4wm5jr23h9x1f2d-ghc-8.8.4/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/1ar9gcmvikdk1wij0cw4fnwvl5i07ag1-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/wbc9s0f2cd0yqr47zjmh94lb03yw75sd-gnutar-1.32/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
builder for '/nix/store/m3nrvchj8brq11f8clpyylky6wmlmqjv-tasty-hspec-1.1.5.1.drv' failed with exit code 1
cannot build derivation '/nix/store/ws5pqgdyxrhklwyfgq2rj6758sp3ydy3-hnix-store-core-0.2.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r731biyf60kfcdkc6xd8al5xz1wb15z8-hnix-0.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/807m6kpj7f9r5is28iqsilq4n87ra518-hocker-1.0.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/807m6kpj7f9r5is28iqsilq4n87ra518-hocker-1.0.6.drv' failed
```
