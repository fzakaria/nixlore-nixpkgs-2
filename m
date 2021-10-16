From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] qt6: build apps with qt6: qarma, qimgv, strawberry
Date: Sat, 16 Oct 2021 14:46:11 +0000
Message-ID: <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/70cffc4f08b1b81baa6d5ec59ef00f3dc881e94b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/strawberry/default.nix |  5 ++++-
 pkgs/tools/misc/qarma/default.nix             | 20 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  5 +++++
 3 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index b607e2c9a0f1..ad45b8708c2f 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -25,7 +25,8 @@
 , p11-kit
 , util-linux
 , qtbase
-, qtx11extras
+, qtx11extras ? null # qt5
+, qt5compat ? null # qt6
 , qttools
 , withGstreamer ? true
 , glib-networking
@@ -62,6 +63,8 @@ mkDerivation rec {
     taglib
     qtbase
     qtx11extras
+  ] ++ lib.optionals (lib.versions.major qtbase.version == "5") [
+    qtx11extras
   ] ++ lib.optionals stdenv.isLinux [
     libpulseaudio
     libselinux
diff --git a/pkgs/tools/misc/qarma/default.nix b/pkgs/tools/misc/qarma/default.nix
index 34b2db9b498d..f641b12f7e72 100644
--- a/pkgs/tools/misc/qarma/default.nix
+++ b/pkgs/tools/misc/qarma/default.nix
@@ -4,25 +4,29 @@
 , wrapQtAppsHook
 , qtbase
 , qmake
-, qtx11extras
+, qtx11extras ? null # qt5
+, qt5compat ? null # qt6
 }:
 
 mkDerivation rec {
   pname = "qarma";
-  version = "2021-10-05";
+  version = "2022-01-16";
 
   src = fetchFromGitHub {
     owner = "luebking";
     repo = pname;
-    rev = "605ea4213406718ba869dd146875195e57488786";
-    sha256 = "KFoFywFeGqNmE1y49DrXJZ1jIK5jMOCOspkkFME+DR8=";
+    rev = "6ee1a72635d0f7974a4e38c348a511f12b593043";
+    sha256 = "P4Hc2Q3id2M9XGexic4hoPTngdV/hYcaizUuc06LuHU=";
   };
 
-  postPatch = ''
-    sed -i.bak -E "s,(target\.path \+=) /usr/bin,\1 $out/bin," qarma.pro
-  '';
+  buildInputs = [
+    qtbase
+  ] ++ lib.optionals (lib.versions.major qtbase.version == "5") [
+    qtx11extras
+  ] ++ lib.optionals (lib.versions.major qtbase.version == "6") [
+    qt5compat
+  ];
 
-  buildInputs = [ qtbase qtx11extras ];
   nativeBuildInputs = [ qmake wrapQtAppsHook ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f70274d4ed6..06331b139072 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5047,6 +5047,7 @@ with pkgs;
   soupault = callPackage ../tools/typesetting/soupault { };
 
   strawberry = libsForQt5.callPackage ../applications/audio/strawberry { };
+  strawberry-qt6 = libsForQt6.callPackage ../applications/audio/strawberry { };
 
   schildichat-desktop = callPackage ../applications/networking/instant-messengers/schildichat/schildichat-desktop.nix {
     inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
@@ -19689,6 +19690,9 @@ with pkgs;
 
   qca2 = callPackage ../development/libraries/qca2 { qt = qt4; };
 
+  qarma = libsForQt5.callPackage ../tools/misc/qarma { };
+  qarma-qt6 = libsForQt6.callPackage ../tools/misc/qarma { };
+
   qimageblitz = callPackage ../development/libraries/qimageblitz {};
 
   qjson = callPackage ../development/libraries/qjson { };
@@ -28487,6 +28491,7 @@ with pkgs;
   qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
 
   qimgv = libsForQt5.callPackage ../applications/graphics/qimgv { };
+  qimgv-qt6 = libsForQt6.callPackage ../applications/graphics/qimgv { };
 
   qlandkartegt = libsForQt514.callPackage ../applications/misc/qlandkartegt {
     gdal = gdal.override {
