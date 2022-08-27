From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fire: Fix on Darwin after bump
Date: Sat, 27 Aug 2022 16:34:56 +0000
Message-ID: <188515.patch.15f87877f129@nixpkgs.nixlore.dev>
In-Reply-To: <188515@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515/commits/15f87877f1291f551b174636e304d54260ec1088
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs at least 10.14 SDK on Darwin, so we need to switch to the 11.0 one.

https://github.com/juce-framework/JUCE/blob/b08520c2de1771af3dfcbfbc0e0b6b0b5eb083b0/modules/juce_core/system/juce_TargetPlatform.h#L147-L148
---
 pkgs/applications/audio/fire/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix          | 5 +++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/fire/default.nix b/pkgs/applications/audio/fire/default.nix
index 77007e81f3fb..54d5bba44661 100644
--- a/pkgs/applications/audio/fire/default.nix
+++ b/pkgs/applications/audio/fire/default.nix
@@ -16,6 +16,8 @@
 , CoreServices
 , DiscRecording
 , CoreAudioKit
+, MetalKit
+, simd
 }:
 
 let
@@ -79,6 +81,8 @@ stdenv.mkDerivation rec {
     CoreServices
     DiscRecording
     CoreAudioKit
+    MetalKit
+    simd
   ];
 
   installPhase = let
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35d5cb226b5b..f12b9dcf38f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27532,8 +27532,9 @@ with pkgs;
 
   filezilla = callPackage ../applications/networking/ftp/filezilla { };
 
-  fire = callPackage ../applications/audio/fire {
-    inherit (darwin.apple_sdk.frameworks) Cocoa WebKit CoreServices DiscRecording CoreAudioKit;
+  fire = darwin.apple_sdk_11_0.callPackage ../applications/audio/fire {
+    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa WebKit CoreServices DiscRecording CoreAudioKit MetalKit;
+    inherit (darwin.apple_sdk_11_0.libs) simd;
   };
 
   buildMozillaMach = opts: callPackage (import ../applications/networking/browsers/firefox/common.nix opts) {};
