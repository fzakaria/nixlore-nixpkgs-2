From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xmage: Convert to use finalAttrs for recursion
Date: Sun, 08 Oct 2023 07:34:40 +0000
Message-ID: <259721.patch.e28b34eecf0a@nixpkgs.nixlore.dev>
In-Reply-To: <259721@nixpkgs.nixlore.dev>
References: <259721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259721/commits/e28b34eecf0a8161a67498948ebb532327550f28
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/games/xmage/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/xmage/default.nix b/pkgs/games/xmage/default.nix
index 1cc1770920e0..9925938f0cb6 100644
--- a/pkgs/games/xmage/default.nix
+++ b/pkgs/games/xmage/default.nix
@@ -4,12 +4,13 @@
 , unzip
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname   = "xmage";
   version = "1.4.50V2";
 
   src = fetchurl {
-    url    = "https://github.com/magefree/mage/releases/download/xmage_${version}/xmage_${version}.zip";
+    url    =
+    "https://github.com/magefree/mage/releases/download/xmage_${finalAttrs.version}/xmage_${finalAttrs.version}.zip";
     sha256 = "sha256-t1peHYwCRy3wiIIwOD3nUyoxSOxbw6B/g++A1ofIbmg=";
   };
 
@@ -38,5 +39,5 @@ EOS
     homepage = "http://xmage.de/";
   };
 
-}
+})
 
