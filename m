From: "Jerry" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Updated Shotcut to 23.07.29 (For real this time!)
Date: Wed, 16 Aug 2023 13:15:33 +0000
Message-ID: <249538.patch.168bd45b13d1@nixpkgs.nixlore.dev>
In-Reply-To: <249538@nixpkgs.nixlore.dev>
References: <249538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249538/commits/168bd45b13d166e7313e9ef0309d1fc39aa08d56
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/shotcut/default.nix | 30 +++++++++------------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index 769af1f5a0a4..dc67f66413d1 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitHub
-, mkDerivation
 , SDL2
 , frei0r
 , ladspaPlugins
@@ -10,18 +9,18 @@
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
   version = "23.07.29";
 
@@ -29,13 +28,10 @@ mkDerivation rec {
     owner = "mltframework";
     repo = "shotcut";
     rev = "v${version}";
-    ### Version 21.09.20
-    # sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
-    ### Version 23.07.29 after 'nix-hash shotcut-linux-x86_64-230729.txz --flat --base32 --type sha256'
-    sha256 = "01ary9y8bkf2wwmj4cgjrisp85inrmqbm37g46raq4kalzhxglk4";
+    sha256 = "hd8xUGvP/8eMO7KQfqLqIkIeG6Z5xENlMOOtNLRcvvU=";
   };
 
-  nativeBuildInputs = [ pkg-config qmake ];
+  nativeBuildInputs = [ pkg-config qttools cmake wrapQtAppsHook ];
   buildInputs = [
     SDL2
     frei0r
@@ -44,16 +40,14 @@ mkDerivation rec {
     mlt
     qtbase
     qtmultimedia
-    qtx11extras
     qtwebsockets
-    qtquickcontrols2
-    qtgraphicaleffects
+    fftw
   ];
 
   env.NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt";
-  qmakeFlags = [
-    "QMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
-    "SHOTCUT_VERSION=${version}"
+  cmakeFlags = [
+    "CMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
+    "-DSHOTCUT_VERSION=${version}"
     "DEFINES+=SHOTCUT_NOUPGRADE"
   ];
 
@@ -74,7 +68,7 @@ mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/share/shotcut
-    cp -r src/qml $out/share/shotcut/
+    cp -r ../src/qml $out/share/shotcut/
   '';
 
   passthru.updateScript = gitUpdater {
