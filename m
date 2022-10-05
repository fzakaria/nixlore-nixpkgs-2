From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] arangodb/default.nix: format with nixpkgs-fmt
Date: Wed, 05 Oct 2022 23:46:38 +0000
Message-ID: <194670.patch.db418cf3d1f1@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670/commits/db418cf3d1f11921fdf58568aece49803ad498a4
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index ee94d8f32ee3..2a294a912c17 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,4 +1,19 @@
-{ stdenv, lib, fetchFromGitHub, openssl, zlib, cmake, python2, python3, perl, snappy, lzo, which, catch2, catch }:
+{ stdenv
+, gcc8Stdenv
+, lib
+, fetchFromGitHub
+, openssl
+, zlib
+, cmake
+, python2
+, python3
+, perl
+, snappy
+, lzo
+, which
+, catch
+, catch2
+}:
 
 let
   common = { stdenv, version, sha256 }: stdenv.mkDerivation {
@@ -22,9 +37,9 @@ let
     buildInputs = [ openssl zlib snappy lzo ];
 
     # prevent failing with "cmake-3.13.4/nix-support/setup-hook: line 10: ./3rdParty/rocksdb/RocksDBConfig.cmake.in: No such file or directory"
-    dontFixCmake       =                     lib.versionAtLeast version "3.5";
+    dontFixCmake = lib.versionAtLeast version "3.5";
     NIX_CFLAGS_COMPILE = lib.optionalString (lib.versionAtLeast version "3.5") "-Wno-error";
-    preConfigure       = lib.optionalString (lib.versionAtLeast version "3.5") "patchShebangs utils";
+    preConfigure = lib.optionalString (lib.versionAtLeast version "3.5") "patchShebangs utils";
 
     postPatch = ''
       ${if lib.versionAtLeast version "3.9"
@@ -61,7 +76,8 @@ let
       maintainers = [ maintainers.flosse maintainers.jsoo1 ];
     };
   };
-in {
+in
+{
   arangodb_3_3 = common {
     stdenv = gcc8Stdenv;
     version = "3.3.24";
