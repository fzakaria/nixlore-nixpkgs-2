From: "luxus" <luxuspur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] adding DisplayServices
Date: Thu, 01 Dec 2022 09:48:32 +0000
Message-ID: <203897.patch.aceaa81d6e99@nixpkgs.nixlore.dev>
In-Reply-To: <203897@nixpkgs.nixlore.dev>
References: <203897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203897/commits/aceaa81d6e9937c2045f00aedf0ae8e74329bd2b
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix | 1 +
 pkgs/os-specific/darwin/apple-sdk/default.nix                 | 2 +-
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix              | 1 +
 pkgs/os-specific/darwin/apple-sdk/impure-deps.nix             | 3 +++
 pkgs/os-specific/darwin/sketchybar/default.nix                | 4 ++--
 pkgs/top-level/all-packages.nix                               | 2 +-
 6 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix
index b8786ec92f6d..317da469bab5 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix
@@ -15,6 +15,7 @@
   SignpostMetrics = {};
   PassKitCore = {};
   SkyLight = {};
+  DisplayServices = {};
 
   # Also expose CoreSymbolication; used by `root` package.
   CoreSymbolication = {};
diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
index 0cf95cbe9c56..f212056623ce 100644
--- a/pkgs/os-specific/darwin/apple-sdk/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/default.nix
@@ -326,7 +326,7 @@ in rec {
         "Versions/A/Frameworks/WebKitLegacy.framework/Versions/A/WebKitLegacy.tbd"
       ];
     });
-  } // lib.genAttrs [ "ContactsPersistence" "CoreSymbolication" "GameCenter" "SkyLight" "UIFoundation" ] (x: tbdOnlyFramework x {});
+  } // lib.genAttrs [ "ContactsPersistence" "CoreSymbolication" "GameCenter" "SkyLight" "DisplayServices" "UIFoundation" ] (x: tbdOnlyFramework x {});
 
   bareFrameworks = lib.mapAttrs framework (import ./frameworks.nix {
     inherit frameworks libs;
diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 0c70d9bc258f..4df92969cb62 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -43,6 +43,7 @@ with frameworks; with libs; {
   DiscRecording           = { inherit libobjc CoreServices IOKit; };
   DiscRecordingUI         = {};
   DiskArbitration         = { inherit IOKit; };
+  DisplayServices         = {};
   EventKit                = {};
   ExceptionHandling       = {};
   FWAUserLib              = {};
diff --git a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
index c111492f2b3d..9b3572d61cd5 100644
--- a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
@@ -191,6 +191,9 @@ rec {
   CoreData = [
     "/System/Library/Frameworks/CoreData.framework"
   ];
+  DisplayServices = [
+    "/System/Library/PrivateFrameworks/DisplayServices.framework/Versions/A/DisplayServices"
+  ];
   Cocoa = [
     "/System/Library/Frameworks/Cocoa.framework"
     "/System/Library/PrivateFrameworks/UIFoundation.framework/Versions/A/UIFoundation"
diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
index 0ff478ad60f1..f18170b47d0a 100644
--- a/pkgs/os-specific/darwin/sketchybar/default.nix
+++ b/pkgs/os-specific/darwin/sketchybar/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, memstreamHook, Carbon, Cocoa, SkyLight }:
+{ lib, stdenv, fetchFromGitHub, memstreamHook, Carbon, Cocoa, SkyLight, DisplayServices }:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-vVOO4rAEp8/h6lkqDwn44GZYIEBrkqsuoDSz3aZs+pQ=";
   };
 
-  buildInputs = [ Carbon Cocoa SkyLight ]
+  buildInputs = [ Carbon Cocoa DisplayServices SkyLight ]
     ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memstreamHook ];
 
   makeFlags = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be3c2791aafb..d5639492f200 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11590,7 +11590,7 @@ with pkgs;
   sixpair = callPackage ../tools/misc/sixpair {};
 
   sketchybar = callPackage ../os-specific/darwin/sketchybar {
-    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa SkyLight;
+    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa SkyLight DisplayServices;
   };
 
   skippy-xd = callPackage ../tools/X11/skippy-xd {};
