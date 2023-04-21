From: "Geoff Norton" <geoff.norton@sony.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Fri, 21 Apr 2023 03:28:28 +0000
Message-ID: <227383.patch.9472021ccd1d@nixpkgs.nixlore.dev>
In-Reply-To: <227383@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383/commits/9472021ccd1dddc074186703fa6f5a65db043967
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 039d7138278b..fb71a3640663 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -5,7 +5,7 @@
 , patches ? []
 }:
 
-{ lib, stdenv, fetchurl, gmp
+{ lib, stdenv, fetchurl, gmp, autoreconfHook
 }:
 
 stdenv.mkDerivation {
@@ -19,6 +19,7 @@ stdenv.mkDerivation {
   inherit patches;
 
   strictDeps = true;
+  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isRiscV && lib.versionOlder version "0.24") [ autoreconfHook ];
   buildInputs = [ gmp ];
 
   inherit configureFlags;
