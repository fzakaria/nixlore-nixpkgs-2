From: "tobim" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/mold/default.nix
Date: Wed, 11 May 2022 05:57:51 +0000
Message-ID: <172452.patch.29ab3b7e5149@nixpkgs.nixlore.dev>
In-Reply-To: <172452@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452/commits/29ab3b7e5149ac9fbf47c8c4e1e928a783f9a5ef
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/mold/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index 3a5659221ca7..03389556e741 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -35,8 +35,7 @@ stdenv.mkDerivation rec {
   wrapperName = "MOLD_WRAPPER";
   coreutils_bin = lib.getBin coreutils;
   postInstall = let
-    targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
-                                          (stdenv.targetPlatform.config + "-");
+    targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
   in ''
     mkdir -p $out/nix-support
 
