From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Revert "termusic: fix builds on Darwin"
Date: Sun, 06 Aug 2023 01:07:43 +0000
Message-ID: <247425.patch.4f90b06f31a7@nixpkgs.nixlore.dev>
In-Reply-To: <247425@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425/commits/4f90b06f31a7222dc218617dc561d699343ee321
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 90670409e9e3c9bcea18335e91f414cf038525b5.
This reverts commit f137ccf1094714b6f0f88b775771c6d826fc2736.
---
 pkgs/applications/audio/termusic/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
index 7af05dfe7347..9f25e87aad1e 100644
--- a/pkgs/applications/audio/termusic/default.nix
+++ b/pkgs/applications/audio/termusic/default.nix
@@ -47,7 +47,6 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.IOKit
     darwin.apple_sdk.frameworks.MediaPlayer
     darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.SystemConfiguration
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
   ];
