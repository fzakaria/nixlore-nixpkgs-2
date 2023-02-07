From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quictls: remove cryptodev
Date: Tue, 07 Feb 2023 22:30:59 +0000
Message-ID: <215193.patch.26206af352b3@nixpkgs.nixlore.dev>
In-Reply-To: <215193@nixpkgs.nixlore.dev>
References: <215193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215193/commits/26206af352b3ed52eba7d2b48bfbead5a7f12d96
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quictls/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
index 5676f54d4f35..f2ea669786e9 100644
--- a/pkgs/development/libraries/quictls/default.nix
+++ b/pkgs/development/libraries/quictls/default.nix
@@ -1,5 +1,4 @@
 { lib, stdenv, fetchurl, buildPackages, perl, coreutils, fetchFromGitHub
-, withCryptodev ? false, cryptodev
 , enableSSL2 ? false
 , enableSSL3 ? false
 , static ? stdenv.hostPlatform.isStatic
@@ -53,10 +52,10 @@ stdenv.mkDerivation rec {
     stdenv.cc.isGNU;
 
   nativeBuildInputs = [ perl removeReferencesTo ];
-  buildInputs = lib.optional withCryptodev cryptodev
+  buildInputs =
     # perl is included to allow the interpreter path fixup hook to set the
     # correct interpreter in c_rehash.
-    ++ lib.optional withPerl perl;
+    lib.optional withPerl perl;
 
   # TODO(@Ericson2314): Improve with mass rebuild
   configurePlatforms = [];
@@ -102,9 +101,6 @@ stdenv.mkDerivation rec {
     "shared" # "shared" builds both shared and static libraries
     "--libdir=lib"
     "--openssldir=etc/ssl"
-  ] ++ lib.optionals withCryptodev [
-    "-DHAVE_CRYPTODEV"
-    "-DUSE_CRYPTODEV_DIGESTS"
   ] ++ lib.optional enableSSL2 "enable-ssl2"
     ++ lib.optional enableSSL3 "enable-ssl3"
     # We select KTLS here instead of the configure-time detection (which we patch out).
