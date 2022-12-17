From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: 3.6.2 -> 4.0
Date: Sat, 17 Dec 2022 21:25:12 +0000
Message-ID: <206614.patch.ba1e9e6b6249@nixpkgs.nixlore.dev>
In-Reply-To: <206614@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614/commits/ba1e9e6b6249b7fb358d8d050d545401124cbaf5
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/darwin.nix  |  6 +--
 pkgs/applications/audio/musescore/default.nix | 44 ++++++++-----------
 .../remove_qtwebengine_install_hack.patch     | 19 --------
 3 files changed, 22 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/audio/musescore/remove_qtwebengine_install_hack.patch

diff --git a/pkgs/applications/audio/musescore/darwin.nix b/pkgs/applications/audio/musescore/darwin.nix
index add56f99d9b3..ce2dbb275615 100644
--- a/pkgs/applications/audio/musescore/darwin.nix
+++ b/pkgs/applications/audio/musescore/darwin.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, undmg }:
 
 let
-  versionComponents = [ "3" "6" "2" "548020600" ];
+  versionComponents = [ "4" "0" "0" ];
   appName = "MuseScore ${builtins.head versionComponents}";
 in
 
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   sourceRoot = "${appName}.app";
 
   src = fetchurl {
-    url =  "https://github.com/musescore/MuseScore/releases/download/v${concatStringsSep "." (take 3 versionComponents)}/MuseScore-${version}.dmg";
-    sha256 = "sha256-lHckfhTTrDzaGwlbnZ5w0O1gMPbRmrmgATIGMY517l0=";
+    url =  "https://github.com/musescore/MuseScore/releases/download/v${concatStringsSep "." (take 2 versionComponents)}/MuseScore-${version}.dmg";
+    hash = "sha256-9WSVJFZdA5IFH2KR3JJcTfsIIA/aGnHXPLRv4gMyjhw=";
   };
 
   buildInputs = [ undmg ];
diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index 573a78a92583..fc68c69839c3 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -1,46 +1,40 @@
-{ mkDerivation, lib, fetchFromGitHub, cmake, pkg-config
-, alsa-lib, freetype, libjack2, lame, libogg, libpulseaudio, libsndfile, libvorbis
-, portaudio, portmidi, qtbase, qtdeclarative, qtgraphicaleffects
-, qtquickcontrols2, qtscript, qtsvg, qttools
-, qtwebengine, qtxmlpatterns
+{ stdenv, lib, fetchFromGitHub, cmake, pkg-config
+, libjack2, libpulseaudio
+, libvorbis, libogg
+, libsndfile, alsa-lib, openssl_1_1, lame
+, qtdeclarative, qtgraphicaleffects, qtscript, qtsvg, qtwebengine
+, qtnetworkauth, qtquickcontrols2, qtxmlpatterns, qttools, qtx11extras
+, wrapQtAppsHook, autoPatchelfHook
 , nixosTests
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "musescore";
-  version = "3.6.2";
+  version = "4.0";
 
   src = fetchFromGitHub {
     owner = "musescore";
     repo = "MuseScore";
     rev = "v${version}";
-    sha256 = "sha256-GBGAD/qdOhoNfDzI+O0EiKgeb86GFJxpci35T6tZ+2s=";
+    hash = "sha256-mc3FYLrzEyUHNFH/P57dWKKHl2Lxew1AQBu+70zmLJs=";
   };
 
-  patches = [
-    ./remove_qtwebengine_install_hack.patch
+  nativeBuildInputs = [
+    cmake pkg-config
+    wrapQtAppsHook
+    autoPatchelfHook
   ];
 
   cmakeFlags = [
     "-DMUSESCORE_BUILD_CONFIG=release"
-    "-DUSE_SYSTEM_FREETYPE=ON"
   ];
 
-  qtWrapperArgs = [
-    # MuseScore JACK backend loads libjack at runtime.
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}"
-    # There are some issues with using the wayland backend, see:
-    # https://musescore.org/en/node/321936
-    "--set-default QT_QPA_PLATFORM xcb"
-  ];
-
-  nativeBuildInputs = [ cmake pkg-config ];
-
   buildInputs = [
-    alsa-lib libjack2 freetype lame libogg libpulseaudio libsndfile libvorbis
-    portaudio portmidi # tesseract
-    qtbase qtdeclarative qtgraphicaleffects qtquickcontrols2
-    qtscript qtsvg qttools qtwebengine qtxmlpatterns
+    libjack2 libpulseaudio libvorbis libogg
+    lame libsndfile alsa-lib openssl_1_1
+    qtnetworkauth qtquickcontrols2 qtxmlpatterns qttools
+    qtx11extras qtdeclarative qtgraphicaleffects qtscript
+    qtsvg qtwebengine
   ];
 
   passthru.tests = nixosTests.musescore;
diff --git a/pkgs/applications/audio/musescore/remove_qtwebengine_install_hack.patch b/pkgs/applications/audio/musescore/remove_qtwebengine_install_hack.patch
deleted file mode 100644
index 57a6092d5852..000000000000
--- a/pkgs/applications/audio/musescore/remove_qtwebengine_install_hack.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/main/CMakeLists.txt
-+++ b/main/CMakeLists.txt
-@@ -220,16 +219,0 @@ else (MINGW)
--      ## install qwebengine core
--      if (NOT APPLE AND USE_WEBENGINE)
--         install(PROGRAMS
--            ${QT_INSTALL_LIBEXECS}/QtWebEngineProcess
--            DESTINATION bin
--            )
--         install(DIRECTORY
--            ${QT_INSTALL_DATA}/resources
--            DESTINATION lib/qt5
--            )
--         install(DIRECTORY
--            ${QT_INSTALL_TRANSLATIONS}/qtwebengine_locales
--            DESTINATION lib/qt5/translations
--            )
--      endif(NOT APPLE AND USE_WEBENGINE)
--
