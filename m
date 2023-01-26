From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Use `mkDerivation` rec instead of `let in`
Date: Thu, 26 Jan 2023 21:39:46 +0000
Message-ID: <212843.patch.144d86bffd76@nixpkgs.nixlore.dev>
In-Reply-To: <212843@nixpkgs.nixlore.dev>
References: <212843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212843/commits/144d86bffd768ad120af4daf0c765e978a9f80cd
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epson-201202w/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
index e9fc4a24b777..3a3353ac5120 100644
--- a/pkgs/misc/drivers/epson-201202w/default.nix
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:
 
-let
-  version = "1.0.0";
-  filterVersion = "1.0.0";
-in
-  stdenv.mkDerivation {
+  stdenv.mkDerivation rec {
+  
+    version = "1.0.0";
+  
+    filterVersion = "1.0.0";
 
     pname = "epson-201202w";
     inherit version;
