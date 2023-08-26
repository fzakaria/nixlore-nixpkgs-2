From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qt5.qtbase: fix cross"
Date: Sat, 26 Aug 2023 23:09:50 +0000
Message-ID: <251681.patch.6e8985702ca9@nixpkgs.nixlore.dev>
In-Reply-To: <251681@nixpkgs.nixlore.dev>
References: <251681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251681/commits/6e8985702ca9896dd6badc74a408db62bf175136
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.15/default.nix           |  3 +--
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh |  2 --
 .../libraries/qt-5/modules/qtbase.nix         | 20 -------------------
 pkgs/development/libraries/qt-5/qtModule.nix  | 12 ++---------
 4 files changed, 3 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 59198a636bba3..04fdf52982573 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -207,8 +207,7 @@ let
         import ../qtModule.nix
         {
           inherit perl;
-          inherit lib stdenv;
-          inherit buildPackages;
+          inherit lib;
           # Use a variant of mkDerivation that does not include wrapQtApplications
           # to avoid cyclic dependencies between Qt modules.
           mkDerivation =
diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 0e23ec1432182..1b57d676e1fc5 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -1,5 +1,4 @@
 if [[ -n "${__nix_qtbase-}" ]]; then
-  if [ -z "${dontWorryAboutQtMismatch-}" ]; then
     # Throw an error if a different version of Qt was already set up.
     if [[ "$__nix_qtbase" != "@dev@" ]]; then
         echo >&2 "Error: detected mismatched Qt dependencies:"
@@ -7,7 +6,6 @@ if [[ -n "${__nix_qtbase-}" ]]; then
         echo >&2 "    $__nix_qtbase"
         exit 1
     fi
-  fi
 else # Only set up Qt once.
 __nix_qtbase="@dev@"
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index ed280cc0151ab..de73bcbe27724 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -28,15 +28,10 @@
 , developerBuild ? false
 , decryptSslTraffic ? false
 , testers
-, buildPackages
 }:
 
 let
   debugSymbols = debug || developerBuild;
-  qtPlatformCross = plat: with plat;
-    if isLinux
-    then "linux-generic-g++"
-    else throw "Please add a qtPlatformCross entry for ${plat.config}";
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -87,11 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which ]
     ++ lib.optionals stdenv.isDarwin [ xcbuild ];
 
-  # `qtbase` expects to find `cc` (with no prefix) in the
-  # `$PATH`, so the following is needed even if
-  # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
   propagatedNativeBuildInputs = [ lndir ];
 
   # libQt5Core links calls CoreFoundation APIs that call into the system ICU. Binaries linked
@@ -171,11 +161,6 @@ stdenv.mkDerivation (finalAttrs: {
     export MAKEFLAGS+=" -j$NIX_BUILD_CORES"
 
     ./bin/syncqt.pl -version $version
-  '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    # QT's configure script will refuse to use pkg-config unless these two environment variables are set
-    export PKG_CONFIG_SYSROOT_DIR=/
-    export PKG_CONFIG_LIBDIR=${lib.getLib pkg-config}/lib
-    echo 'QMAKE_PKG_CONFIG=''$''${CROSS_COMPILE}pkg-config' >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
   '';
 
   postConfigure = ''
@@ -223,8 +208,6 @@ stdenv.mkDerivation (finalAttrs: {
   # To prevent these failures, we need to override PostgreSQL detection.
   PSQL_LIBS = lib.optionalString (postgresql != null) "-L${postgresql.lib}/lib -lpq";
 
-  # do not pass --host and --build to configureFlags as QT's configure script doesn't understand them
-  configurePlatforms = [ ];
   # TODO Remove obsolete and useless flags once the build will be totally mastered
   configureFlags = [
     "-plugindir $(out)/$(qtPluginPrefix)"
@@ -251,9 +234,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-L" "${icu.out}/lib"
     "-I" "${icu.dev}/include"
     "-pch"
-  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "-device ${qtPlatformCross stdenv.hostPlatform}"
-    "-device-option CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ]
   ++ lib.optional debugSymbols "-debug"
   ++ lib.optionals developerBuild [
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 75deee58ea604..9abd9fabc9576 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -1,8 +1,4 @@
-{ lib
-, stdenv
-, mkDerivation, perl
-, buildPackages
-}:
+{ lib, mkDerivation, perl }:
 
 let inherit (lib) licenses maintainers platforms; in
 
@@ -21,8 +17,7 @@ mkDerivation (args // {
   patches = (args.patches or []) ++ (patches.${pname} or []);
 
   nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl self.qmake ];
-  propagatedBuildInputs = (args.qtInputs or []) ++ (args.propagatedBuildInputs or []);
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
 
   outputs = args.outputs or [ "out" "dev" ];
   setOutputFlags = args.setOutputFlags or false;
@@ -79,7 +74,4 @@ mkDerivation (args // {
     maintainers = with maintainers; [ qknight ttuegel periklis bkchr ];
     platforms = platforms.unix;
   } // (args.meta or {});
-
-} // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
-  dontWorryAboutQtMismatch = true;
 })
