From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] termusic: fix builds on Darwin
Date: Sun, 06 Aug 2023 01:07:45 +0000
Message-ID: <247425.patch.847b914d2eb4@nixpkgs.nixlore.dev>
In-Reply-To: <247425@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425/commits/847b914d2eb4e9798a138e20d29ef4b9f4dd03ed
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/termusic/default.nix | 22 +++++++++++++-------
 pkgs/top-level/all-packages.nix              |  4 +++-
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
index 9f25e87aad1e..0df3cfcb46b8 100644
--- a/pkgs/applications/audio/termusic/default.nix
+++ b/pkgs/applications/audio/termusic/default.nix
@@ -1,15 +1,21 @@
 {
   alsa-lib
-, darwin
+, AppKit
+, CoreAudio
+, CoreGraphics
 , dbus
+, Foundation
 , fetchFromGitHub
 , glib
 , gst_all_1
+, IOKit
 , lib
+, MediaPlayer
 , openssl
 , pkg-config
 , protobuf
 , rustPlatform
+, Security
 , sqlite
 , stdenv
 }:
@@ -40,13 +46,13 @@ rustPlatform.buildRustPackage rec {
     openssl
     sqlite
   ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.AppKit
-    darwin.apple_sdk.frameworks.CoreAudio
-    darwin.apple_sdk.frameworks.CoreGraphics
-    darwin.apple_sdk.frameworks.Foundation
-    darwin.apple_sdk.frameworks.IOKit
-    darwin.apple_sdk.frameworks.MediaPlayer
-    darwin.apple_sdk.frameworks.Security
+    AppKit
+    CoreAudio
+    CoreGraphics
+    Foundation
+    IOKit
+    MediaPlayer
+    Security
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a92fd8175608..fa5fb7e66aa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1938,7 +1938,9 @@ with pkgs;
 
   tere = callPackage ../tools/misc/tere { };
 
-  termusic = darwin.apple_sdk_11_0.callPackage ../applications/audio/termusic { };
+  termusic = darwin.apple_sdk_11_0.callPackage ../applications/audio/termusic {
+    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudio CoreGraphics Foundation IOKit MediaPlayer Security;
+  };
 
   tfk8s = callPackage ../tools/misc/tfk8s { };
 
