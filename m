From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aragorn: fix format
Date: Thu, 08 Jun 2023 03:28:46 +0000
Message-ID: <236565.patch.597e4e865245@nixpkgs.nixlore.dev>
In-Reply-To: <236565@nixpkgs.nixlore.dev>
References: <236565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236565/commits/597e4e8652452df886c863c4ccc671ddb491ecae
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use finalAttrs instead of rec
- add runHook
---
 .../science/biology/aragorn/default.nix       | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/biology/aragorn/default.nix b/pkgs/applications/science/biology/aragorn/default.nix
index 4d5b3a4d017a..4ee8501e8e13 100644
--- a/pkgs/applications/science/biology/aragorn/default.nix
+++ b/pkgs/applications/science/biology/aragorn/default.nix
@@ -1,4 +1,8 @@
-{ lib, stdenv, fetchurl, installShellFiles }:
+{ lib
+, stdenv
+, fetchurl
+, installShellFiles
+}:
 let
   man = fetchurl {
     url = "https://web.archive.org/web/20230608093053if_/http://www.ansikte.se/ARAGORN/Downloads/aragorn.1";
@@ -6,12 +10,12 @@ let
   };
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.2.41";
   pname = "aragorn";
 
   src = fetchurl {
-    url = "http://www.ansikte.se/ARAGORN/Downloads/aragorn${version}.c";
+    url = "http://www.ansikte.se/ARAGORN/Downloads/aragorn${finalAttrs.version}.c";
     hash = "sha256-kqMcxcCwrRbU17AZkZibd18H0oFd8TX+bj6riPXpf0o=";
   };
 
@@ -22,12 +26,20 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
+    runHook preBuild
+
     $CC -O3 -ffast-math -finline-functions -o aragorn $src
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin && cp aragorn $out/bin
     installManPage ${man}
+
+    runHook postInstall
   '';
 
   meta = with lib; {
@@ -37,4 +49,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.bzizou ];
     platforms = platforms.unix;
   };
-}
+})
