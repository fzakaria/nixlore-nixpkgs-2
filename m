From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] gnused: apply gnulib.passthru.longdouble-redirect-patch
Date: Mon, 25 Apr 2022 07:27:10 +0000
Message-ID: <170215.patch.1fa5ff7d5d12@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215/commits/1fa5ff7d5d126e3a9d43781483af2edf6c4833d0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gnused/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
index f493e4f358d6..35e707acaf9b 100644
--- a/pkgs/tools/text/gnused/default.nix
+++ b/pkgs/tools/text/gnused/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchurl, perl }:
+{ lib, stdenv, fetchurl, perl
+, gnulib }:
 
 stdenv.mkDerivation rec {
   pname = "gnused";
@@ -12,6 +13,13 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "info" ];
 
   nativeBuildInputs = [ perl ];
+
+  patches = [
+    # this change to gnused's vendored copy of gnulib is already
+    # merged upstream; we can drop this patch on the next version bump
+    gnulib.passthru.longdouble-redirect-patch
+  ];
+
   preConfigure = "patchShebangs ./build-aux/help2man";
 
   # Prevents attempts of running 'help2man' on cross-built binaries.
