From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] etlegacy: reduce amount of local vars
Date: Sat, 19 Aug 2023 20:36:58 +0000
Message-ID: <250249.patch.918f740a6775@nixpkgs.nixlore.dev>
In-Reply-To: <250249@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249/commits/918f740a6775fec57fdd5d27cde2e1303ed7bc9f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/etlegacy/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
index 94faf5d42e80..33c92f026cd8 100644
--- a/pkgs/games/etlegacy/default.nix
+++ b/pkgs/games/etlegacy/default.nix
@@ -24,15 +24,14 @@
   cjson,
 }: let
   version = "2.81.1";
-  pkgname = "etlegacy";
-  mirror = "https://mirror.etlegacy.com";
+
   fetchAsset = {
     asset,
     sha256,
   }:
     fetchurl
     {
-      url = mirror + "/etmain/" + asset;
+      url = "https://mirror.etlegacy.com/etmain/${asset}";
       inherit sha256;
     };
   pak0 =
@@ -64,8 +63,8 @@
     then "etl.i386"
     else "etl.x86_64";
 in
-  stdenv.mkDerivation rec {
-    pname = pkgname;
+  stdenv.mkDerivation {
+    pname = "etlegacy";
     inherit version;
 
     src = fetchFromGitHub {
