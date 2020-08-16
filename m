From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nim: add `minimal` option that is stripped of its dependencies
Date: Sun, 16 Aug 2020 09:32:08 +0000
Message-ID: <95569.patch.da5f53542645@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569/commits/da5f53542645fdc240fa170af771fecd5367c7c0
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `makeBinaryWrapper` we preferably keep the closure small so it can
be used early on during bootstrapping.
---
 pkgs/development/compilers/nim/default.nix | 27 ++++++++++++++++------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 543a6120577f..dac4135e394f 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -1,10 +1,12 @@
 # based on https://github.com/nim-lang/Nim/blob/v0.18.0/.travis.yml
 
-{ stdenv, lib, fetchurl, makeWrapper, openssl, pcre, readline,
-  boehmgc, sfml, sqlite }:
+{ stdenv, lib, fetchurl, makeWrapper, openssl, pcre, readline
+, boehmgc, sfml, sqlite
+, minimal ? false
+}:
 
 stdenv.mkDerivation rec {
-  pname = "nim";
+  pname = "nim" + lib.optionalString (!minimal) "-minimal";
   version = "1.2.6";
 
   src = fetchurl {
@@ -14,7 +16,13 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  NIX_LDFLAGS = "-lcrypto -lpcre -lreadline -lgc -lsqlite3";
+  NIX_LDFLAGS = toString(lib.optionals (!minimal) [
+    "-lcrypto"
+    "-lgc"
+    "-lpcre"
+    "-lreadline"
+    "-lsqlite3"
+  ]);
 
   # we could create a separate derivation for the "written in c" version of nim
   # used for bootstrapping, but koch insists on moving the nim compiler around
@@ -24,8 +32,13 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
-  buildInputs = [
-    openssl pcre readline boehmgc sfml sqlite
+  buildInputs = lib.optionals (!minimal) [
+    pcre
+    readline
+    boehmgc
+    openssl
+    sfml
+    sqlite
   ];
 
   buildPhase = ''
@@ -63,7 +76,7 @@ stdenv.mkDerivation rec {
     description = "Statically typed, imperative programming language";
     homepage = "https://nim-lang.org/";
     license = licenses.mit;
-    maintainers = with maintainers; [ ehmry ];
+    maintainers = with maintainers; [ ehmry ] ++ lib.optionals (!minimal) [ fridh ];
     platforms = with platforms; linux ++ darwin; # arbitrary
   };
 }
