From: "Misha Gusarov" <dottedmag@dottedmag.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-pam: Optionally build with libxcrypt
Date: Tue, 02 Mar 2021 00:03:22 +0000
Message-ID: <114794.patch.e3dd2def91d0@nixpkgs.nixlore.dev>
In-Reply-To: <114794@nixpkgs.nixlore.dev>
References: <114794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114794/commits/e3dd2def91d06804640116af8abbe0c5b5949b05
X-GitHub-Login: dottedmag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables support for new password hashing functions in PAM.

A part of #112371.
---
 pkgs/os-specific/linux/pam/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
index a697bb17a43c..fb993699494f 100644
--- a/pkgs/os-specific/linux/pam/default.nix
+++ b/pkgs/os-specific/linux/pam/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, buildPackages, fetchurl, flex, cracklib, db4, gettext
 , nixosTests
+, withLibxcrypt ? false, libxcrypt
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +18,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ flex ]
     ++ lib.optional stdenv.buildPlatform.isDarwin gettext;
 
-  buildInputs = [ cracklib db4 ];
+  buildInputs = [ cracklib db4 ]
+    ++ lib.optional withLibxcrypt libxcrypt;
 
   enableParallelBuilding = true;
 
