From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] gp2c: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:26 +0000
Message-ID: <601557.patch.4f03e14b0c45@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/4f03e14b0c45c4c890c28c00dcb2ba66aa2fff30
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gp2c/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gp2c/package.nix b/pkgs/by-name/gp/gp2c/package.nix
index d1fb5834ca5e..c694fc2f5692 100644
--- a/pkgs/by-name/gp/gp2c/package.nix
+++ b/pkgs/by-name/gp/gp2c/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   pari,
   perl,
 }:
@@ -15,9 +16,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-Zav0CBYF2Rua780Nit0WGMeZvRH9ckB4DNBkLuwYnm0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ perl ];
+
   buildInputs = [
+    bashNonInteractive # Shebang of gp2c-run
     pari
-    perl
   ];
 
   configureFlags = [
