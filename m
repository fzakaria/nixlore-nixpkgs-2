From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Fri, 08 Jan 2021 13:57:05 +0000
Message-ID: <108765.c756768054@nixpkgs.nixlore.dev>
In-Reply-To: <108765@nixpkgs.nixlore.dev>
References: <108765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765#issuecomment-756768054
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout unfortunately I have no idea this is the first time I'm interacting with Haskell dependencies outside of little projects. `dhall-json` depends on [`tasty-silver`](https://github.com/dhall-lang/dhall-haskell/blob/master/dhall-json/dhall-json.cabal#L128) but only for tests so maybe that explains the stackage inclusion? But it only depends on `tasty-silver >= 3.0` which is a pretty broad range in terms of time that passed between version bumps in the `3.x` range. So that shouldn't force `tasty 1.4`. [`tasty-hunit`](https://github.com/feuerbach/tasty/blob/master/hunit/tasty-hunit.cabal#L35) also won't cause this.

Yet it won't build without it :(

`overrideScope` also doesn't do the trick here as it now seems to be too broad;
```patch
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 05740979b8a..46d14aa85a6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -937,7 +937,9 @@ self: super: {
 
   # Generate cli completions for dhall.
   dhall = generateOptparseApplicativeCompletion "dhall" super.dhall;
-  dhall-json = generateOptparseApplicativeCompletions ["dhall-to-json" "dhall-to-yaml"] super.dhall-json;
+  dhall-json = generateOptparseApplicativeCompletions ["dhall-to-json" "dhall-to-yaml"] (super.dhall-json.overrideScope (self: super: {
+      tasty = pkgs.haskellPackages.tasty_1_4_0_2;
+  }));
   dhall-nix = generateOptparseApplicativeCompletion "dhall-to-nix" super.dhall-nix;
 
   # https://github.com/haskell-hvr/netrc/pull/2#issuecomment-469526558
```
```
Configuring tasty-ant-xml-1.1.7...
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
tasty >=0.10 && <1.4

builder for '/nix/store/2a701jh8wyf6qrd0l0ghx0ifbc4ldhz6-tasty-ant-xml-1.1.7.drv' failed with exit code 1
building '/nix/store/a96clw8f6jjsvdmwa0zjhymxsbgbc224-ListLike-4.7.4.drv'...
cannot build derivation '/nix/store/d931vimdfq1g5zicqqcjy5hp6kyjr8vi-scientific-0.3.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/23d192qgdb5x642n6q2w9amaadba281s-dhall-json-1.7.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/23d192qgdb5x642n6q2w9amaadba281s-dhall-json-1.7.4.drv' failed
```
I think my PR is one of those "makes a very specific thing work" fixes but it's probably not the right thing to do here, at least that's my feeling :\

For posterity, this is the original error that prompted this PR
```
  /nix/store/7nsr5djbz05pfj2kf260cdqy21h7dwaa-dhall-json-1.7.4.drv
building '/nix/store/0rg75x8l3s4y7mskx3nvdi7la72mjhbf-tasty-silver-3.2.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/517wgv7ii4jc440r525gw5f9gjmk07ac-ghc-8.10.3.
unpacking sources
unpacking source archive /nix/store/y0iwpsgbig7vjrj5s9hm9cr2cy16vp08-tasty-silver-3.2.1.tar.gz
source root is tasty-silver-3.2.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file tasty-silver-3.2.1/tests/test.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/tmp/nix-build-tasty-silver-3.2.1.drv-0/setup-package.conf.d -j4 -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /private/tmp/nix-build-tasty-silver-3.2.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/y81lpjmg0q588kz3hb0idcpfw6hbcd5g-tasty-silver-3.2.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/7ymhwn5pb9fkpxxw04142zs5bp073f0z-tasty-silver-3.2.1-doc/share/doc/tasty-silver-3.2.1 --with-gcc=clang --package-db=/private/tmp/nix-build-tasty-silver-3.2.1.drv-0/package.conf.d --ghc-options=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --extra-include-dirs=/nix/store/jrbjxz6670s4hjj18mgq5nn35yg79vh1-libc++-7.1.0/include --extra-lib-dirs=/nix/store/jrbjxz6670s4hjj18mgq5nn35yg79vh1-libc++-7.1.0/lib --extra-include-dirs=/nix/store/l1dz56sfk1ayqz7igqah52jdhil6cf32-libc++abi-7.1.0/include --extra-lib-dirs=/nix/store/l1dz56sfk1ayqz7igqah52jdhil6cf32-libc++abi-7.1.0/lib --extra-include-dirs=/nix/store/yzyaggdax6xxd8mp7c4pc2wahpmpxss7-compiler-rt-7.1.0-dev/include --extra-lib-dirs=/nix/store/i7y5w01bg0qa5m5ki89wbhdcvdlim3rq-compiler-rt-7.1.0/lib --extra-lib-dirs=/nix/store/26ka1cznkwk0bsfc1rg5c29f648ylybd-ncurses-6.2/lib --extra-lib-dirs=/nix/store/jj168y4bc6qnzwcgaqrspwhhyihbcj9v-libffi-3.3/lib --extra-lib-dirs=/nix/store/hm6ny7xhmdxkpj7ydxpk8hiqcss54wag-gmp-6.2.1/lib --extra-include-dirs=/nix/store/hxcwxf1bhx8dhlyzjyzcgpw91b66cnrw-libiconv-osx-10.12.6/include --extra-lib-dirs=/nix/store/hxcwxf1bhx8dhlyzjyzcgpw91b66cnrw-libiconv-osx-10.12.6/lib --extra-framework-dirs=/nix/store/y90c707k7h5lk2pidnjsafnri6aa4fn6-swift-corefoundation/Library/Frameworks
Using Parsec parser
Configuring tasty-silver-3.2.1...
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
tasty >=1.4
```
