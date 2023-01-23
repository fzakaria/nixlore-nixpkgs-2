From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc94: package builds fail if Requires.private in required pc file are not available in the build environment
Date: Mon, 23 Jan 2023 00:22:35 +0000
Message-ID: <212192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212192
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
On unstable (or haskell-updates):
```
nix build .\#haskell.packages.ghc94.zeromq4-haskell
AWS error 'RequestTimeTooSkewed' (The difference between the request time and the current time is too large.), will retry in 0 ms
note: keeping build directory '/tmp/nix-build-zeromq4-haskell-0.8.0.drv-9'
error: builder for '/nix/store/xrngj1m9gnsibw4hnyy1vi9rq8hdfii0-zeromq4-haskell-0.8.0.drv' failed with exit code 1;
       last 40 log lines:
       > setupCompilerEnvironmentPhase
       > Build with /nix/store/x2vrl5gaixpkb7n4ln5l4yc9jfk67paw-ghc-9.4.2.
       > unpacking sources
       > unpacking source archive /nix/store/7ky7gw17j54jh2hcb4v12y8m6qpdxddr-zeromq4-haskell-0.8.0.tar.gz
       > source root is zeromq4-haskell-0.8.0
       > patching sources
       > compileBuildDriverPhase
       > setupCompileFlags: -package-db=/build/tmp.ndjihHELrA/setup-package.conf.d -j8 +RTS -A64M -RTS -threaded -rtsopts
       > [1 of 2] Compiling Main             ( Setup.hs, /build/tmp.ndjihHELrA/Main.o )
       > [2 of 2] Linking Setup
       > configuring
       > configureFlags: --verbose --prefix=/nix/store/rm9273r57lrqjlasipjgcfj4q4nxl22z-zeromq4-haskell-0.8.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/yymdz2ks5ym0z1ghfrlj2hj5aqipc72y-zeromq4-haskell-0.8.0-doc/share/doc/zeromq4-haskell-0.8.0 --with-gcc=gcc --package-db=/build/tmp.ndjihHELrA/package.conf.d --ghc-options=-j8 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --ghc-options=-haddock --extra-lib-dirs=/nix/store/v94mvmxwak89z8y1ijv1nhzp4j3h9jxm-ncurses-6.3-p20220507/lib --extra-lib-dirs=/nix/store/fynz7l60dnqphimnm6l090pckv5scx7b-libffi-3.4.4/lib --extra-lib-dirs=/nix/store/iqpqnl4fz14xsyfhv6950cxw10yfm04c-gmp-with-cxx-6.2.1/lib --extra-include-dirs=/nix/store/52gssbvmlrbx3vka6j64chihl2a3lmn4-zeromq-4.3.4/include --extra-lib-dirs=/nix/store/52gssbvmlrbx3vka6j64chihl2a3lmn4-zeromq-4.3.4/lib
       > Using Parsec parser
       > Configuring zeromq4-haskell-0.8.0...
       > Dependency async >=2.0 && <3.0: using async-2.2.4
       > Dependency base >=3 && <5: using base-4.17.0.0
       > Dependency bytestring >=0.10: using bytestring-0.11.3.1
       > Dependency containers >=0.5: using containers-0.6.6
       > Dependency exceptions >=0.6 && <1.0: using exceptions-0.10.5
       > Dependency monad-control >=1.0: using monad-control-1.0.3.1
       > Dependency semigroups >=0.8: using semigroups-0.20
       > Dependency transformers >=0.3: using transformers-0.5.6.2
       > Dependency transformers-base >=0.4: using transformers-base-0.4.6
       > Dependency QuickCheck >=2.6: using QuickCheck-2.14.2
       > Dependency async: using async-2.2.4
       > Dependency base >=3 && <5: using base-4.17.0.0
       > Dependency bytestring: using bytestring-0.11.3.1
       > Dependency tasty >=0.8: using tasty-1.4.3
       > Dependency tasty-hunit >=0.8: using tasty-hunit-0.10.0.3
       > Dependency tasty-quickcheck >=0.8: using tasty-quickcheck-0.10.2
       > Dependency zeromq4-haskell: using zeromq4-haskell-0.8.0
       > Dependency libzmq >=4.0 && <5.0: using version 4.3.4
       > Error: Setup:
       > '/nix/store/5cip8xpjb9g10nwyzyslxpck3anc4r4h-pkg-config-wrapper-0.29.2/bin/pkg-config'
       > exited with an error:
       > Package libsodium was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `libsodium.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'libsodium', required by 'libzmq', not found
       >
       For full logs, run 'nix log /nix/store/xrngj1m9gnsibw4hnyy1vi9rq8hdfii0-zeromq4-haskell-0.8.0.drv'.
```
### Build log
```
log here if short otherwise a link to a gist
```
### Additional context
zeromq got updated with a new dep libsodium [here](https://github.com/NixOS/nixpkgs/pull/128453/files). I tried first adding

I tried first to add to a haskell overlay `zeromq4-haskell = hfinal.lib.addPkgconfigDepend libsodium.dev hprev.zeromq4-haskell ;` to no avail. Moving libsodium to propagatedBuildInputs instead of buildInputs seems to fix it but not sure that's the proper fix ?

### Notify maintainers

### Metadata
nixpkgs 5ed481943351e9fd354aeb557679624224de38d5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212192
