From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] termusic: fix builds on Darwin
Date: Sun, 06 Aug 2023 01:07:40 +0000
Message-ID: <247425.patch.2f095d6d7880@nixpkgs.nixlore.dev>
In-Reply-To: <247425@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425/commits/2f095d6d78802ca902a06ddb65b64433ca3c4116
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/termusic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
index 19de3b27d9c0..9f25e87aad1e 100644
--- a/pkgs/applications/audio/termusic/default.nix
+++ b/pkgs/applications/audio/termusic/default.nix
@@ -45,6 +45,7 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.CoreGraphics
     darwin.apple_sdk.frameworks.Foundation
     darwin.apple_sdk.frameworks.IOKit
+    darwin.apple_sdk.frameworks.MediaPlayer
     darwin.apple_sdk.frameworks.Security
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
