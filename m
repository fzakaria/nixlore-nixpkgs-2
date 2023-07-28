From: "Sander Niemeijer" <sander.niemeijer@stcorp.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiledb: don't require AVX2 instructions
Date: Fri, 28 Jul 2023 14:31:46 +0000
Message-ID: <245884.patch.0e9d57971c0b@nixpkgs.nixlore.dev>
In-Reply-To: <245884@nixpkgs.nixlore.dev>
References: <245884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245884/commits/0e9d57971c0bd3bec20481b8972f71b1ab782047
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disables AVX2 support when it is not supported by the `hostPlatform`'s CPU.
The newly added `useAVX2` option allows overriding the default.
---
 pkgs/development/libraries/tiledb/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
index 163e35971a77..21c63f71221e 100644
--- a/pkgs/development/libraries/tiledb/default.nix
+++ b/pkgs/development/libraries/tiledb/default.nix
@@ -17,6 +17,7 @@
 , gtest
 , doxygen
 , fixDarwinDylibNames
+, useAVX2 ? stdenv.hostPlatform.avx2Support
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
   # unaccelerated routines.
   cmakeFlags = [
     "-DTILEDB_WERROR=0"
-  ];
+  ] ++ lib.optional (!useAVX2) "-DCOMPILER_SUPPORTS_AVX2=FALSE";
 
   nativeBuildInputs = [
     clang-tools
