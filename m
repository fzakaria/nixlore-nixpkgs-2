From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] termusic: fix builds on x86_64 Darwin
Date: Sun, 06 Aug 2023 01:07:41 +0000
Message-ID: <247425.patch.f137ccf10947@nixpkgs.nixlore.dev>
In-Reply-To: <247425@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425/commits/f137ccf1094714b6f0f88b775771c6d826fc2736
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/termusic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
index 9f25e87aad1e..c87beb0dc218 100644
--- a/pkgs/applications/audio/termusic/default.nix
+++ b/pkgs/applications/audio/termusic/default.nix
@@ -12,6 +12,7 @@
 , rustPlatform
 , sqlite
 , stdenv
+, SystemConfiguration
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.IOKit
     darwin.apple_sdk.frameworks.MediaPlayer
     darwin.apple_sdk.frameworks.Security
+    SystemConfiguration
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
   ];
