From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight-qt: build with qt6
Date: Wed, 30 Aug 2023 21:55:35 +0000
Message-ID: <252446.patch.0d5523984268@nixpkgs.nixlore.dev>
In-Reply-To: <252446@nixpkgs.nixlore.dev>
References: <252446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252446/commits/0d5523984268a31e09f989ca01b868656e49eb0e
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/moonlight-qt/default.nix | 11 ++++++++---
 pkgs/top-level/all-packages.nix                 |  2 +-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/moonlight-qt/default.nix b/pkgs/applications/misc/moonlight-qt/default.nix
index 178265aeb733c..082aa8f733bd0 100644
--- a/pkgs/applications/misc/moonlight-qt/default.nix
+++ b/pkgs/applications/misc/moonlight-qt/default.nix
@@ -4,7 +4,9 @@
 , wrapQtAppsHook
 , pkg-config
 , qmake
-, qtquickcontrols2
+, qtdeclarative
+, qtwayland
+, qtsvg
 , SDL2
 , SDL2_ttf
 , libva
@@ -20,7 +22,7 @@
 }:
 
 let
-  inherit (darwin.apple_sdk_11_0.frameworks) AVFoundation AppKit AudioUnit VideoToolbox;
+  inherit (darwin.apple_sdk_11_0.frameworks) AVFoundation AppKit AudioUnit Cocoa VideoToolbox;
 in
 
 stdenv.mkDerivation rec {
@@ -44,7 +46,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    qtquickcontrols2
+    qtdeclarative
+    qtsvg
     SDL2
     SDL2_ttf
     openssl
@@ -57,10 +60,12 @@ stdenv.mkDerivation rec {
     alsa-lib
     libpulseaudio
     wayland
+    qtwayland
   ] ++ lib.optionals stdenv.isDarwin [
     AVFoundation
     AppKit
     AudioUnit
+    Cocoa
     VideoToolbox
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7052925659ada..29ae6f8c96e44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33791,7 +33791,7 @@ with pkgs;
 
   moonlight-embedded = callPackage ../applications/misc/moonlight-embedded { };
 
-  moonlight-qt = libsForQt5.callPackage ../applications/misc/moonlight-qt {
+  moonlight-qt = qt6Packages.callPackage ../applications/misc/moonlight-qt {
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
     SDL2 = buildPackages.SDL2.override {
       drmSupport = stdenv.isLinux;
