From: "Jerry" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 21.09.20 -> 23.07.29
Date: Sat, 19 Aug 2023 13:14:34 +0000
Message-ID: <250186.patch.4a963eac11cf@nixpkgs.nixlore.dev>
In-Reply-To: <250186@nixpkgs.nixlore.dev>
References: <250186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250186/commits/4a963eac11cf729844df8922ee166ed87d03c407
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/shotcut/default.nix | 31 +++++++++------------
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 14 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index 5abc6c47a134..11b9c4598cab 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitHub
-, mkDerivation
 , SDL2
 , frei0r
 , ladspaPlugins
@@ -10,29 +9,29 @@
 , pkg-config
 , qtbase
 , qtmultimedia
-, qtx11extras
 , qtwebsockets
-, qtquickcontrols2
-, qtgraphicaleffects
-, qmake
+, cmake
 , qttools
+, wrapQtAppsHook
 , gitUpdater
+, stdenv
+, fftw
 }:
 
 assert lib.versionAtLeast mlt.version "6.24.0";
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "shotcut";
-  version = "21.09.20";
+  version = "23.07.29";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     rev = "v${version}";
-    sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
+    hash = "sha256-hd8xUGvP/8eMO7KQfqLqIkIeG6Z5xENlMOOtNLRcvvU=";
   };
 
-  nativeBuildInputs = [ pkg-config qmake ];
+  nativeBuildInputs = [ pkg-config qttools cmake wrapQtAppsHook ];
   buildInputs = [
     SDL2
     frei0r
@@ -41,17 +40,13 @@ mkDerivation rec {
     mlt
     qtbase
     qtmultimedia
-    qtx11extras
     qtwebsockets
-    qtquickcontrols2
-    qtgraphicaleffects
+    fftw
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt";
-  qmakeFlags = [
-    "QMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
-    "SHOTCUT_VERSION=${version}"
-    "DEFINES+=SHOTCUT_NOUPGRADE"
+  env.NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt -DSHOTCUT_NOUPGRADE";
+  cmakeFlags = [
+    "-DSHOTCUT_VERSION=${version}"
   ];
 
   prePatch = ''
@@ -71,7 +66,7 @@ mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/share/shotcut
-    cp -r src/qml $out/share/shotcut/
+    cp -r ../src/qml $out/share/shotcut/
   '';
 
   passthru.updateScript = gitUpdater {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e5c7dab7de4..1397dbfae32f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34081,7 +34081,7 @@ with pkgs;
 
   shod = callPackage ../applications/window-managers/shod { };
 
-  shotcut = libsForQt5.callPackage ../applications/video/shotcut { };
+  shotcut = qt6Packages.callPackage ../applications/video/shotcut { };
 
   shogun = callPackage ../applications/science/machine-learning/shogun {
     opencv = opencv3;
