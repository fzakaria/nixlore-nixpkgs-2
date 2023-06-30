From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: Get rid of `configurePlatforms = []`
Date: Fri, 30 Jun 2023 02:49:36 +0000
Message-ID: <240637.patch.059ba13a23b9@nixpkgs.nixlore.dev>
In-Reply-To: <240637@nixpkgs.nixlore.dev>
References: <240637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240637/commits/059ba13a23b9363564babd2c53daa862e3892bf4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't needed now that we use env vars.

Co-authored-by: Artturin <Artturin@artturin.com>
---
 .../networking/browsers/firefox/common.nix    |  3 --
 .../terminal-emulators/ctx/default.nix        |  1 -
 pkgs/applications/video/mplayer/default.nix   |  1 -
 pkgs/applications/video/omxplayer/default.nix |  1 -
 pkgs/build-support/ocaml/dune.nix             |  1 -
 .../compilers/ghc/8.10.2-binary.nix           |  1 -
 .../compilers/ghc/8.10.7-binary.nix           |  1 -
 .../compilers/ghc/8.6.5-binary.nix            |  1 -
 .../compilers/ghc/9.2.4-binary.nix            |  1 -
 pkgs/development/compilers/rust/rustc.nix     |  1 -
 .../haskell-modules/generic-builder.nix       |  2 -
 .../interpreters/perl/intepreter.nix          |  3 --
 .../interpreters/spidermonkey/common.nix      |  4 --
 .../libraries/aspell/dictionaries.nix         |  2 -
 pkgs/development/libraries/boost/generic.nix  |  1 -
 pkgs/development/libraries/ffmpeg/generic.nix |  1 -
 pkgs/development/libraries/libav/default.nix  |  1 -
 .../libraries/liburing/default.nix            |  3 --
 pkgs/development/libraries/libvpx/1_8.nix     |  1 -
 pkgs/development/libraries/libvpx/default.nix |  1 -
 pkgs/development/libraries/ntl/default.nix    |  5 ---
 .../development/libraries/openssl/default.nix |  1 -
 .../physics/fastjet-contrib/default.nix       |  5 ---
 .../libraries/qt-4.x/4.8/default.nix          |  1 -
 .../development/libraries/quictls/default.nix |  1 -
 pkgs/development/libraries/zlib/default.nix   |  1 -
 .../ocaml-modules/javalib/default.nix         |  1 -
 .../ocaml-modules/labltk/default.nix          |  1 -
 .../ocaml-modules/ocamlnet/default.nix        |  1 -
 .../ocaml-modules/ocsigen-server/default.nix  |  1 -
 .../ocaml-modules/sawja/default.nix           |  1 -
 .../ocaml-modules/uchar/default.nix           |  1 -
 .../ocaml-modules/uuidm/default.nix           |  1 -
 .../ocaml-modules/zarith/default.nix          |  1 -
 .../tools/build-managers/cmake/default.nix    |  4 --
 .../tools/misc/luarocks/default.nix           |  4 --
 pkgs/development/tools/ocaml/dune/1.nix       |  1 -
 pkgs/development/tools/ocaml/dune/2.nix       |  1 -
 pkgs/development/tools/ocaml/dune/3.nix       |  1 -
 .../tools/ocaml/findlib/default.nix           |  1 -
 .../tools/ocaml/js_of_ocaml/compiler.nix      |  1 -
 pkgs/development/web/nodejs/nodejs.nix        |  2 -
 pkgs/misc/sndio/default.nix                   |  1 -
 .../linux/game-devices-udev-rules/default.nix | 37 +++++++++++++++++++
 pkgs/servers/http/nginx/generic.nix           |  1 -
 pkgs/tools/misc/lesspipe/default.nix          |  1 -
 pkgs/tools/security/rhash/default.nix         |  1 -
 47 files changed, 37 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/os-specific/linux/game-devices-udev-rules/default.nix

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 3224f31df366..233c13c62865 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -375,9 +375,6 @@ buildStdenv.mkDerivation {
     export LD_PRELOAD=${mimalloc}/lib/libmimalloc.so
   '';
 
-  # firefox has a different definition of configurePlatforms from nixpkgs, see configureFlags
-  configurePlatforms = [ ];
-
   configureFlags = [
     "--disable-tests"
     "--disable-updater"
diff --git a/pkgs/applications/terminal-emulators/ctx/default.nix b/pkgs/applications/terminal-emulators/ctx/default.nix
index 47f0fd702fa3..3ce3597fb831 100644
--- a/pkgs/applications/terminal-emulators/ctx/default.nix
+++ b/pkgs/applications/terminal-emulators/ctx/default.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation {
 
   configureScript = "./configure.sh";
   configureFlags = lib.optional enableFb "--enable-fb";
-  configurePlatforms = [];
   dontAddPrefix = true;
   dontDisableStatic = true;
 
diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index e384c1f5c194..e0ce00936cf0 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation rec {
     ++ (with darwin.apple_sdk.frameworks; optionals stdenv.isDarwin [ Cocoa OpenGL ])
     ;
 
-  configurePlatforms = [ ];
   configureFlags = with lib; [
     "--enable-freetype"
     (if fontconfigSupport then "--enable-fontconfig" else "--disable-fontconfig")
diff --git a/pkgs/applications/video/omxplayer/default.nix b/pkgs/applications/video/omxplayer/default.nix
index e01d0a2f49c7..1c1dca87d73e 100644
--- a/pkgs/applications/video/omxplayer/default.nix
+++ b/pkgs/applications/video/omxplayer/default.nix
@@ -19,7 +19,6 @@ let
       sha256 = "03s1zsprz5p6gjgwwqcf7b6cvzwwid6l8k7bamx9i0f1iwkgdm0j";
     };
 
-    configurePlatforms = [ ];
     configureFlags = [
       "--arch=${stdenv.hostPlatform.parsed.cpu.name}"
     ] ++ lib.optionals stdenv.hostPlatform.isAarch32 [
diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 972244f80b0a..373c04126ea1 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation ({
 
   inherit enableParallelBuilding;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
index 41461a26d425..832006d9680d 100644
--- a/pkgs/development/compilers/ghc/8.10.2-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.2-binary.nix
@@ -294,7 +294,6 @@ stdenv.mkDerivation rec {
     stdenv.targetPlatform.isAarch32
     "LD=ld.gold";
 
-  configurePlatforms = [ ];
   configureFlags = [
     "--with-gmp-includes=${lib.getDev gmp}/include"
     # Note `--with-gmp-libraries` does nothing for GHC bindists:
diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index 22552fa67fb2..f17a604a89a3 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -292,7 +292,6 @@ stdenv.mkDerivation rec {
     stdenv.targetPlatform.isAarch32
     "LD=ld.gold";
 
-  configurePlatforms = [ ];
   configureFlags = [
     "--with-gmp-includes=${lib.getDev gmp}/include"
     # Note `--with-gmp-libraries` does nothing for GHC bindists:
diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
index d7d2578cdc49..89e3b71800ae 100644
--- a/pkgs/development/compilers/ghc/8.6.5-binary.nix
+++ b/pkgs/development/compilers/ghc/8.6.5-binary.nix
@@ -137,7 +137,6 @@ stdenv.mkDerivation rec {
       find ./ghc-${version}/rts -name "libHSrts*.a" -exec ''${OBJCOPY:-objcopy} --redefine-sym __strdup=strdup {} \;
     '';
 
-  configurePlatforms = [ ];
   configureFlags = [
     "--with-gmp-includes=${lib.getDev gmp}/include"
     # Note `--with-gmp-libraries` does nothing for GHC bindists:
diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
index 79b006ce5537..adbbe52fc1f5 100644
--- a/pkgs/development/compilers/ghc/9.2.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.2.4-binary.nix
@@ -273,7 +273,6 @@ stdenv.mkDerivation rec {
     stdenv.targetPlatform.isAarch32
     "LD=ld.gold";
 
-  configurePlatforms = [ ];
   configureFlags = [
     "--with-gmp-includes=${lib.getDev gmpUsed}/include"
     # Note `--with-gmp-libraries` does nothing for GHC bindists:
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 4cf4bdfb3e50..b30dd7aa868c 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -211,7 +211,6 @@ in stdenv.mkDerivation rec {
     rm $out/lib/rustlib/uninstall.sh
   '';
 
-  configurePlatforms = [];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 382f6715dc9f..32e0c66b9264 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -456,8 +456,6 @@ stdenv.mkDerivation ({
     runHook postCompileBuildDriver
   '';
 
-  # Cabal takes flags like `--configure-option=--host=...` instead
-  configurePlatforms = [];
   inherit configureFlags;
 
   # Note: the options here must be always added, regardless of whether the
diff --git a/pkgs/development/interpreters/perl/intepreter.nix b/pkgs/development/interpreters/perl/intepreter.nix
index 70a0914b70a9..dfbcc731ccb8 100644
--- a/pkgs/development/interpreters/perl/intepreter.nix
+++ b/pkgs/development/interpreters/perl/intepreter.nix
@@ -158,9 +158,6 @@ stdenv.mkDerivation (rec {
     sed -i 's,\(libswanted.*\)pthread,\1,g' Configure
   '';
 
-  # Default perl does not support --host= & co.
-  configurePlatforms = [ ];
-
   setupHook = ./setup-hook.sh;
 
   # copied from python
diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 244a699fd54b..8a6541c7a702 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -126,10 +126,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     "--target=${stdenv.hostPlatform.config}"
   ];
 
-  # mkDerivation by default appends --build/--host to configureFlags when cross compiling
-  # These defaults are bogus for Spidermonkey - avoid passing them by providing an empty list
-  configurePlatforms = [ ];
-
   enableParallelBuilding = true;
 
   # cc-rs insists on using -mabi=lp64 (soft-float) for riscv64,
diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index ea8a2133c82b..905120f0ec5b 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -45,8 +45,6 @@ let
 
       dontAddPrefix = true;
 
-      configurePlatforms = [ ];
-
       preBuild = "makeFlagsArray=(dictdir=$out/lib/aspell datadir=$out/lib/aspell)";
 
       meta = {
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 228536a9ecfd..2d0b6126dd74 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -191,7 +191,6 @@ stdenv.mkDerivation {
     ++ lib.optional enableNumpy python.pkgs.numpy;
 
   configureScript = "./bootstrap.sh";
-  configurePlatforms = [];
   dontDisableStatic = true;
   dontAddStaticConfigureFlags = true;
   configureFlags = [
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 7e11c60beb0d..9b0de271723f 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -361,7 +361,6 @@ stdenv.mkDerivation (finalAttrs: {
       }
     ));
 
-  configurePlatforms = [];
   setOutputFlags = false; # Only accepts some of them
   configureFlags = [
     #mingw64 is internally treated as mingw32, so 32 and 64 make no difference here
diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
index 283c2034be7e..88ee405c0043 100644
--- a/pkgs/development/libraries/libav/default.nix
+++ b/pkgs/development/libraries/libav/default.nix
@@ -52,7 +52,6 @@ let
       substituteInPlace ./configure --replace "#! /bin/sh" "#!${bash}/bin/sh"
     '';
 
-    configurePlatforms = [];
     configureFlags = assert lib.all (x: x!=null) buildInputs; [
       "--arch=${stdenv.hostPlatform.parsed.cpu.name}"
       "--target_os=${stdenv.hostPlatform.parsed.kernel.name}"
diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
index 0f1757f4e618..fed51066144c 100644
--- a/pkgs/development/libraries/liburing/default.nix
+++ b/pkgs/development/libraries/liburing/default.nix
@@ -19,9 +19,6 @@ stdenv.mkDerivation rec {
     "--mandir=${placeholder "man"}/share/man"
   ];
 
-  # Doesn't recognize platform flags
-  configurePlatforms = [];
-
   outputs = [ "out" "bin" "dev" "man" ];
 
   postInstall = ''
diff --git a/pkgs/development/libraries/libvpx/1_8.nix b/pkgs/development/libraries/libvpx/1_8.nix
index 643dcb4d8f40..06cd72580808 100644
--- a/pkgs/development/libraries/libvpx/1_8.nix
+++ b/pkgs/development/libraries/libvpx/1_8.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation rec {
   outputs = [ "bin" "dev" "out" ];
   setOutputFlags = false;
 
-  configurePlatforms = [];
   configureFlags = [
     (enableFeature (vp8EncoderSupport || vp8DecoderSupport) "vp8")
     (enableFeature vp8EncoderSupport "vp8-encoder")
diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
index 2a77677680d9..49237a5f3680 100644
--- a/pkgs/development/libraries/libvpx/default.nix
+++ b/pkgs/development/libraries/libvpx/default.nix
@@ -103,7 +103,6 @@ stdenv.mkDerivation rec {
   outputs = [ "bin" "dev" "out" ];
   setOutputFlags = false;
 
-  configurePlatforms = [];
   configureFlags = [
     (enableFeature (vp8EncoderSupport || vp8DecoderSupport) "vp8")
     (enableFeature vp8EncoderSupport "vp8-encoder")
diff --git a/pkgs/development/libraries/ntl/default.nix b/pkgs/development/libraries/ntl/default.nix
index 9335bec35ce8..f204ae68fb52 100644
--- a/pkgs/development/libraries/ntl/default.nix
+++ b/pkgs/development/libraries/ntl/default.nix
@@ -35,11 +35,6 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true; # DEF_PREFIX instead
 
-  # Written in perl, does not support autoconf-style
-  # --build=/--host= options:
-  #   Error: unrecognized option: --build=x86_64-unknown-linux-gnu
-  configurePlatforms = [ ];
-
   # reference: http://shoup.net/ntl/doc/tour-unix.html
   configureFlags = [
     "DEF_PREFIX=$(out)"
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 548b5ee1f2c6..7bdc2017d51b 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -77,7 +77,6 @@ let
       ++ lib.optional withZlib zlib;
 
     # TODO(@Ericson2314): Improve with mass rebuild
-    configurePlatforms = [];
     configureScript = {
         armv5tel-linux = "./Configure linux-armv4 -march=armv5te";
         armv6l-linux = "./Configure linux-armv4 -march=armv6";
diff --git a/pkgs/development/libraries/physics/fastjet-contrib/default.nix b/pkgs/development/libraries/physics/fastjet-contrib/default.nix
index 5310ffc279d3..ac33f178fda1 100644
--- a/pkgs/development/libraries/physics/fastjet-contrib/default.nix
+++ b/pkgs/development/libraries/physics/fastjet-contrib/default.nix
@@ -18,11 +18,6 @@ stdenv.mkDerivation rec {
     patchShebangs ./configure ./utils/check.sh ./utils/install-sh
   '';
 
-  # Written in shell manually, does not support autoconf-style
-  # --build=/--host= options:
-  #   Error: --build=x86_64-unknown-linux-gnu: unrecognised argument
-  configurePlatforms = [ ];
-
   enableParallelBuilding = true;
 
   doCheck = true;
diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 68a300ac250d..87df83d19d1c 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -145,7 +145,6 @@ stdenv.mkDerivation rec {
 
   prefixKey = "-prefix ";
 
-  configurePlatforms = [];
   configureFlags = let
     mk = cond: name: "-${lib.optionalString (!cond) "no-"}${name}";
     platformFlag =
diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
index 5f56c451f8be..b778eb2ffe78 100644
--- a/pkgs/development/libraries/quictls/default.nix
+++ b/pkgs/development/libraries/quictls/default.nix
@@ -53,7 +53,6 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optional withCryptodev cryptodev;
 
   # TODO(@Ericson2314): Improve with mass rebuild
-  configurePlatforms = [];
   configureScript = {
       armv5tel-linux = "./Configure linux-armv4 -march=armv5te";
       armv6l-linux = "./Configure linux-armv4 -march=armv6";
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 051a55df8e49..c45201d11daf 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -107,7 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
   # We don't strip on static cross-compilation because of reports that native
   # stripping corrupted the target library; see commit 12e960f5 for the report.
   dontStrip = stdenv.hostPlatform != stdenv.buildPlatform && static;
-  configurePlatforms = [];
 
   installFlags = lib.optionals (stdenv.hostPlatform.libc == "msvcrt") [
     "BINARY_PATH=$(out)/bin"
diff --git a/pkgs/development/ocaml-modules/javalib/default.nix b/pkgs/development/ocaml-modules/javalib/default.nix
index 5675e10dbad1..a64ee1b2ebb4 100644
--- a/pkgs/development/ocaml-modules/javalib/default.nix
+++ b/pkgs/development/ocaml-modules/javalib/default.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
   configureScript = "./configure.sh";
   dontAddPrefix = "true";
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [ ];
 
   propagatedBuildInputs = [ camlzip extlib ];
 
diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
index 465c82da1210..8c71ec54c584 100644
--- a/pkgs/development/ocaml-modules/labltk/default.nix
+++ b/pkgs/development/ocaml-modules/labltk/default.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--use-findlib" "--installbindir" "$(out)/bin" ];
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   buildFlags = [ "all" "opt" ];
 
diff --git a/pkgs/development/ocaml-modules/ocamlnet/default.nix b/pkgs/development/ocaml-modules/ocamlnet/default.nix
index c650155ff382..f594aaf36750 100644
--- a/pkgs/development/ocaml-modules/ocamlnet/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnet/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   preConfigure = ''
     configureFlagsArray=(
diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index f4225c917dbd..f42f14b664b4 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -43,7 +43,6 @@ buildDunePackage rec {
 
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   postConfigure = ''
     make -C src confs
diff --git a/pkgs/development/ocaml-modules/sawja/default.nix b/pkgs/development/ocaml-modules/sawja/default.nix
index a5d042fc1907..126d1fd29262 100644
--- a/pkgs/development/ocaml-modules/sawja/default.nix
+++ b/pkgs/development/ocaml-modules/sawja/default.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation {
   configureScript = "./configure.sh";
   dontAddPrefix = "true";
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   propagatedBuildInputs = [ javalib ];
 
diff --git a/pkgs/development/ocaml-modules/uchar/default.nix b/pkgs/development/ocaml-modules/uchar/default.nix
index 09004e8a9438..cdac480962fe 100644
--- a/pkgs/development/ocaml-modules/uchar/default.nix
+++ b/pkgs/development/ocaml-modules/uchar/default.nix
@@ -15,7 +15,6 @@ stdenv.mkDerivation rec {
 
   buildPhase = "ocaml pkg/build.ml native=true native-dynlink=${lib.boolToString withShared}";
   installPhase = "${opaline}/bin/opaline -libdir $OCAMLFIND_DESTDIR";
-  configurePlatforms = [ ];
 
   meta = {
     description = "Compatibility library for OCaml’s Uchar module";
diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
index 949737d28ee0..8fe5cab9a2e5 100644
--- a/pkgs/development/ocaml-modules/uuidm/default.nix
+++ b/pkgs/development/ocaml-modules/uuidm/default.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
-  configurePlatforms = [];
   buildInputs = [ topkg cmdliner ];
 
   inherit (topkg) buildPhase installPhase;
diff --git a/pkgs/development/ocaml-modules/zarith/default.nix b/pkgs/development/ocaml-modules/zarith/default.nix
index 70f0be8c7af8..3a3d619cdc5c 100644
--- a/pkgs/development/ocaml-modules/zarith/default.nix
+++ b/pkgs/development/ocaml-modules/zarith/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
   configureFlags = [ "-installdir ${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib" ];
 
   preInstall = "mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs";
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 00715130a000..c38f22e47c30 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -148,10 +148,6 @@ stdenv.mkDerivation (finalAttrs: {
   dontUseCmakeConfigure = true;
   enableParallelBuilding = true;
 
-  # This isn't an autoconf configure script; triples are passed via
-  # CMAKE_SYSTEM_NAME, etc.
-  configurePlatforms = [ ];
-
   doCheck = false; # fails
 
   meta = {
diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index c8d36a1e3313..8b7c3c751d12 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -42,10 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/luarocks/core/cfg.lua --subst-var-by 'darwinMinVersion' '${stdenv.targetPlatform.darwinMinVersion}'
   '';
 
-  # Manually written ./configure does not support --build= or --host=:
-  #   Error: Unknown flag: --build=x86_64-unknown-linux-gnu
-  configurePlatforms = [ ];
-
   preConfigure = ''
     lua -e "" || {
         luajit -e "" && {
diff --git a/pkgs/development/tools/ocaml/dune/1.nix b/pkgs/development/tools/ocaml/dune/1.nix
index d6d3863afab8..74d47d496007 100644
--- a/pkgs/development/tools/ocaml/dune/1.nix
+++ b/pkgs/development/tools/ocaml/dune/1.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   meta = with lib; {
     homepage = "https://dune.build/";
diff --git a/pkgs/development/tools/ocaml/dune/2.nix b/pkgs/development/tools/ocaml/dune/2.nix
index 65f8c7eda3ca..c87032b71b6d 100644
--- a/pkgs/development/tools/ocaml/dune/2.nix
+++ b/pkgs/development/tools/ocaml/dune/2.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   installFlags = [ "PREFIX=${placeholder "out"}" "LIBDIR=$(OCAMLFIND_DESTDIR)" ];
 
diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index 1fe1383203f0..44a990377f32 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   installFlags = [ "PREFIX=${placeholder "out"}" "LIBDIR=$(OCAMLFIND_DESTDIR)" ];
 
diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index ac4050d9f283..16d65fbb28ed 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix=true;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
 
   configureFlags = [
       "-bindir" "${placeholder "out"}/bin"
diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
index de8906dba44b..39bdc9b75b9e 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
@@ -17,7 +17,6 @@ buildDunePackage rec {
   nativeBuildInputs = [ menhir ];
   buildInputs = [ cmdliner ppxlib ];
 
-  configurePlatforms = [];
   propagatedBuildInputs = [ menhirLib yojson findlib ];
 
   meta = {
diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 75690367ec93..7481e5c0193a 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -90,8 +90,6 @@ let
       "--with-arm-float-abi=${gcc.float-abi}"
     ]) ++ extraConfigFlags;
 
-    configurePlatforms = [];
-
     dontDisableStatic = true;
 
     enableParallelBuilding = true;
diff --git a/pkgs/misc/sndio/default.nix b/pkgs/misc/sndio/default.nix
index a65c0cd7b0f5..5b7e7562de0f 100644
--- a/pkgs/misc/sndio/default.nix
+++ b/pkgs/misc/sndio/default.nix
@@ -11,7 +11,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib;
-  configurePlatforms = [];
 
   postInstall = ''
     install -Dm644 contrib/sndiod.service $out/lib/systemd/system/sndiod.service
diff --git a/pkgs/os-specific/linux/game-devices-udev-rules/default.nix b/pkgs/os-specific/linux/game-devices-udev-rules/default.nix
new file mode 100644
index 000000000000..103eb6c2ffb1
--- /dev/null
+++ b/pkgs/os-specific/linux/game-devices-udev-rules/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+}:
+stdenv.mkDerivation rec {
+  pname = "game-devices-udev-rules";
+  version = "0.21";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "fabiscafe";
+    repo = "game-devices-udev";
+    rev = version;
+    hash = "sha256-Yy91yDF5BSDTTlr/Pj8e0UklPooEdzvRW8mkhdHtHVo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 -t "$out/lib/udev/rules.d" *.rules
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Udev rules to make supported controllers available with user-grade permissions";
+    homepage = "https://codeberg.org/fabiscafe/game-devices-udev";
+    license = licenses.mit;
+    longDescription = ''
+      These udev rules are intended to be used as a package under 'services.udev.packages'.
+      They will not be activated if installed as 'environment.systemPackages' or 'users.user.<user>.packages'.
+
+      Additionally, you may need to enable 'hardware.uinput'.
+    '';
+    platforms = platforms.linux;
+    maintainers = with maintainers; [keenanweaver];
+  };
+}
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 63ce7f759066..488e4d252b2a 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -124,7 +124,6 @@ stdenv.mkDerivation {
     "-Wno-error=stringop-overread"
   ] ++ lib.optional stdenv.isDarwin "-Wno-error=deprecated-declarations");
 
-  configurePlatforms = [];
 
   # Disable _multioutConfig hook which adds --bindir=$out/bin into configureFlags,
   # which breaks build, since nginx does not actually use autoconf.
diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index 039d08e451ab..9b92c99b212b 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [ "--shell=${bash}/bin/bash" "--prefix=/" ];
-  configurePlatforms = [ ];
 
   dontBuild = true;
 
diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
index 6e73375be208..c31d8a69502d 100644
--- a/pkgs/tools/security/rhash/default.nix
+++ b/pkgs/tools/security/rhash/default.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation rec {
   # configure script is not autotools-based, doesn't support these options
   dontAddStaticConfigureFlags = true;
 
-  configurePlatforms = [ ];
 
   configureFlags = [
     "--ar=${stdenv.cc.targetPrefix}ar"
