From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] drop gnused gnulib.passthru.longdouble-redirect-patch
Date: Mon, 25 Apr 2022 07:27:21 +0000
Message-ID: <170215.patch.0ce0096e8f6c@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215/commits/0ce0096e8f6c01c554b072144aa30af1e74bfbb3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d455973ece7f51907e86fa4e69947ae0eca6bfa1.
---
 pkgs/tools/text/gnused/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
index 35e707acaf9b..f493e4f358d6 100644
--- a/pkgs/tools/text/gnused/default.nix
+++ b/pkgs/tools/text/gnused/default.nix
@@ -1,5 +1,4 @@
-{ lib, stdenv, fetchurl, perl
-, gnulib }:
+{ lib, stdenv, fetchurl, perl }:
 
 stdenv.mkDerivation rec {
   pname = "gnused";
@@ -13,13 +12,6 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "info" ];
 
   nativeBuildInputs = [ perl ];
-
-  patches = [
-    # this change to gnused's vendored copy of gnulib is already
-    # merged upstream; we can drop this patch on the next version bump
-    gnulib.passthru.longdouble-redirect-patch
-  ];
-
   preConfigure = "patchShebangs ./build-aux/help2man";
 
   # Prevents attempts of running 'help2man' on cross-built binaries.
