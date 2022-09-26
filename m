From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garble: fix file path on non-x86_64 platforms
Date: Mon, 26 Sep 2022 15:37:57 +0000
Message-ID: <193051.patch.0fe9ca7fabac@nixpkgs.nixlore.dev>
In-Reply-To: <193051@nixpkgs.nixlore.dev>
References: <193051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193051/commits/0fe9ca7fabac1a2cf3d96d52f0f03560df0218dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/garble/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/garble/default.nix b/pkgs/development/tools/garble/default.nix
index 835c4edd67de..0d01de127edf 100644
--- a/pkgs/development/tools/garble/default.nix
+++ b/pkgs/development/tools/garble/default.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
 
   preBuild = lib.optionalString (!stdenv.isx86_64) ''
     # The test assumex amd64 assembly
-    rm testdata/scripts/asm.txt
+    rm testdata/script/asm.txtar
   '';
 
   meta = {
