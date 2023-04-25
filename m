From: "Dylan Frankland" <dfrankland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopenshot-audio: add Accelerate framework dependency
Date: Tue, 25 Apr 2023 21:34:36 +0000
Message-ID: <228206.patch.42e64593d55c@nixpkgs.nixlore.dev>
In-Reply-To: <228206@nixpkgs.nixlore.dev>
References: <228206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228206/commits/42e64593d55c8519f167f9a13f3ab0197374ac34
X-GitHub-Login: dfrankland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added in [v0.2.1](https://github.com/OpenShot/libopenshot-audio/releases/tag/v0.2.1)
---
 .../video/openshot-qt/libopenshot-audio.nix   | 26 ++++++++++---------
 pkgs/top-level/qt5-packages.nix               |  2 +-
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/video/openshot-qt/libopenshot-audio.nix b/pkgs/applications/video/openshot-qt/libopenshot-audio.nix
index 0c028a4a046f..1400be78b9f5 100644
--- a/pkgs/applications/video/openshot-qt/libopenshot-audio.nix
+++ b/pkgs/applications/video/openshot-qt/libopenshot-audio.nix
@@ -13,6 +13,7 @@
 , libXrandr
 , pkg-config
 , zlib
+, Accelerate
 , AGL
 , Cocoa
 , Foundation
@@ -43,18 +44,19 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals stdenv.isLinux [
     alsa-lib
   ] ++ (if stdenv.isDarwin then [
-      AGL
-      Cocoa
-      Foundation
-      zlib
-    ] else [
-      libX11
-      libXcursor
-      libXext
-      libXft
-      libXinerama
-      libXrandr
-    ]);
+    Accelerate
+    AGL
+    Cocoa
+    Foundation
+    zlib
+  ] else [
+    libX11
+    libXcursor
+    libXext
+    libXft
+    libXinerama
+    libXrandr
+  ]);
 
   doCheck = false;
 
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 567795e68f70..ce2d13ed52e9 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -131,7 +131,7 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
   packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
 
   libopenshot-audio = callPackage ../applications/video/openshot-qt/libopenshot-audio.nix {
-    inherit (pkgs.darwin.apple_sdk.frameworks) AGL Cocoa Foundation;
+    inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate AGL Cocoa Foundation;
   };
 
   libqglviewer = callPackage ../development/libraries/libqglviewer {
