From: "s.seidenath" <sebastian.seidenath@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] crawl: removed null argument
Date: Mon, 24 Jul 2023 18:53:16 +0000
Message-ID: <245227.patch.948a90dfa64f@nixpkgs.nixlore.dev>
In-Reply-To: <245227@nixpkgs.nixlore.dev>
References: <245227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245227/commits/948a90dfa64f69514be213f683eb91c7d09374f5
X-GitHub-Login: FurstPlattner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/crawl/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index ffbb3e2a9ec5..ccc797128139 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -24,7 +24,7 @@
 , buildPackages
 
   # MacOS / Darwin builds
-, darwin ? null
+, darwin
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals tileMode [ freetype libGL libGLU libpng SDL2 SDL2_image  ]
     ++ lib.optional enableSound SDL2_mixer
     ++ (lib.optionals stdenv.isDarwin (
-    assert (lib.assertMsg (darwin != null) "Must have darwin frameworks available for darwin builds");
     with darwin.apple_sdk.frameworks; [
       AppKit
       AudioUnit
