From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm-config-native --libs --link-shared fails because it can't find libLLVM-9.so
Date: Sat, 19 Jun 2021 22:07:29 +0000
Message-ID: <127505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127505
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```console
$ nix-build -A pkgsCross.aarch64-multiplatform.llvmPackages_9.llvm.dev
$ ./result-dev/bin/llvm-config-native --libs --link-shared
llvm-config: error: libLLVM-9.so is missing
```
**To Reproduce**

More specifically I was trying to get `haskellPackages.llvm-hs` to cross compile (which may or may not be possible).
This is what I have so far which seems to work, but it fails doing `configurePhase` with the above error. Adding
`llvmPackages_9.llvm.lib` (or `llvmPackages_9.libllvm`) to `librarySystemDepends` or `libraryPkgconfigDepends`
does not help.

Note: The patch should be applied on top of  #127494 to get the dependencies of `llvm-hs` to cross-compile.
```diff
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 161712d594b..649be69c69a 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -240,7 +240,19 @@ self: super: builtins.intersectAttrs super {
   caramia = dontCheck super.caramia;
 
   # requires llvm 9 specifically https://github.com/llvm-hs/llvm-hs/#building-from-source
-  llvm-hs = super.llvm-hs.override { llvm-config = pkgs.llvm_9; };
+  llvm-hs = overrideCabal (super.llvm-hs.override {
+    # llvm-config should not come from buildPackages since it needs
+    # to tell us something about LLVM for the host platform. Luckily
+    # the llvm package contains llvm-config-native for this job.
+    llvm-config = pkgs.lib.getDev pkgs.llvmPackages_9.llvm;
+  }) (drv: {
+    # For debugging purposes
+    configureFlags = [ "-v3" ] ++ drv.configureFlags or [];
+    # Use llvm-config-native when we are cross compiling
+    postPatch = pkgs.lib.optionalString (with pkgs.stdenv; hostPlatform != buildPlatform) ''
+      substituteInPlace Setup.hs --replace llvm-config llvm-config-native
+    '' + (drv.postPatch or "");
+  });
 
   # Needs help finding LLVM.
   spaceprobe = addBuildTool super.spaceprobe self.llvmPackages.llvm;
```
Build log:
```
lukas@wolfgang ~/s/n/nixpkgs (haskell-cross-fixes)> nix-build -A pkgsCross.aarch64-multiplatform.haskellPackages.llvm-hs
these derivations will be built:
  /nix/store/bc8nmnn87pf0fjiwrdsbm5rb262svxra-llvm-hs-9.0.1-aarch64-unknown-linux-gnu.drv
building '/nix/store/bc8nmnn87pf0fjiwrdsbm5rb262svxra-llvm-hs-9.0.1-aarch64-unknown-linux-gnu.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/g4ylg7rmfikskbg9iryc1i8zcik7paq6-aarch64-unknown-linux-gnu-ghc-8.10.4.
unpacking sources
unpacking source archive /nix/store/2xmdp36vnlr5kpxw3wi4lpcsjc6qma77-llvm-hs-9.0.1.tar.gz
source root is llvm-hs-9.0.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file llvm-hs-9.0.1/test/Test.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
updateAutotoolsGnuConfigScriptsPhase
configuring
configureFlags: --verbose --prefix=/nix/store/d5fdjy2xlk1dj6v1mhnbyjvd9larynvx-llvm-hs-9.0.1-aarch64-unknown-linux-gnu --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/kvwp4hd2cwr00bmq1547x7gi48b8q41v-llvm-hs-9.0.1-aarch64-unknown-linux-gnu-doc/share/doc/llvm-hs-9.0.1 --with-gcc=aarch64-unknown-linux-gnu-gcc --package-db=/build/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --configure-option=--host=aarch64-unknown-linux-gnu --with-ghc=aarch64-unknown-linux-gnu-ghc --with-ghc-pkg=aarch64-unknown-linux-gnu-ghc-pkg --with-gcc=aarch64-unknown-linux-gnu-cc --with-ld=aarch64-unknown-linux-gnu-ld --with-ar=aarch64-unknown-linux-gnu-ar --with-hsc2hs=aarch64-unknown-linux-gnu-hsc2hs --with-strip=aarch64-unknown-linux-gnu-strip --hsc2hs-option=--cross-compile -v3 --extra-lib-dirs=/nix/store/hqp6jjj8rcb34cvmv048kn7nxfsnj3xp-ncurses-6.2-aarch64-unknown-linux-gnu/lib --extra-lib-dirs=/nix/store/d4x417p5phnf95xja1wl2v6jmc179c6y-libffi-3.3-aarch64-unknown-linux-gnu/lib --extra-lib-dirs=/nix/store/qbip7mr9r4cz6vh3bs5gsr6xc6d30hiq-gmp-6.2.1-aarch64-unknown-linux-gnu/lib
Using Parsec parser
Searching for llvm-config-native-9.0 in path.
Cannot find llvm-config-native-9.0 on the path
Searching for llvm-config-native-9 in path.
Cannot find llvm-config-native-9 on the path
Searching for llvm-config-native in path.
Found llvm-config-native at
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native --version
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native
is version 9.0.1
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native --cxxflags
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native --includedir
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native --libdir
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native --version
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native --libs --link-shared
/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native
returned ExitFailure 1 with error message:
llvm-config: error: libLLVM-9.so is missing
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Program/Run.hs:160:7 in Cabal-3.2.1.0:Distribution.Simple.Program.Run
  getProgramInvocationOutput, called at libraries/Cabal/Cabal/Distribution/Simple/Program.hs:152:3 in Cabal-3.2.1.0:Distribution.Simple.Program
  getProgramOutput, called at Setup.hs:80:12 in main:Main
Setup:
'/nix/store/6kky4f7ncgrff79skd2lqmgah6vwqyk4-llvm-aarch64-unknown-linux-gnu-9.0.1-dev/bin/llvm-config-native'
exited with an error:
llvm-config: error: libLLVM-9.so is missing

builder for '/nix/store/bc8nmnn87pf0fjiwrdsbm5rb262svxra-llvm-hs-9.0.1-aarch64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/bc8nmnn87pf0fjiwrdsbm5rb262svxra-llvm-hs-9.0.1-aarch64-unknown-linux-gnu.drv' failed
```
cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127505
