From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wxGTK32: remove libSystem hack
Date: Sun, 16 Apr 2023 15:50:40 +0000
Message-ID: <226497.patch.578eedf197d0@nixpkgs.nixlore.dev>
In-Reply-To: <226497@nixpkgs.nixlore.dev>
References: <226497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226497/commits/578eedf197d0d53f721afcd64647bfdbbf32d211
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxwidgets/wxGTK32.nix | 4 ++--
 pkgs/top-level/all-packages.nix                  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
index 8dbc6f87061d..ae299a267220 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK32.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
@@ -35,6 +35,7 @@
 , AVFoundation
 , AVKit
 , WebKit
+, System
 }:
 let
   catch = fetchFromGitHub {
@@ -93,6 +94,7 @@ stdenv.mkDerivation rec {
     AVFoundation
     AVKit
     WebKit
+    System
   ];
 
   propagatedBuildInputs = lib.optional stdenv.isDarwin AGL;
@@ -123,8 +125,6 @@ stdenv.mkDerivation rec {
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace configure \
       --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-    substituteInPlace configure \
-      --replace "-framework System" "-lSystem"
   '';
 
   postInstall = "
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e04ff4ab3e2..2a1824fbf050 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24524,7 +24524,7 @@ with pkgs;
 
   wxGTK32 = callPackage ../development/libraries/wxwidgets/wxGTK32.nix {
     inherit (darwin.stubs) setfile;
-    inherit (darwin.apple_sdk.frameworks) AGL Carbon Cocoa Kernel QTKit AVFoundation AVKit WebKit;
+    inherit (darwin.apple_sdk.frameworks) AGL Carbon Cocoa Kernel QTKit AVFoundation AVKit WebKit System;
   };
 
   wxSVG = callPackage ../development/libraries/wxSVG {
