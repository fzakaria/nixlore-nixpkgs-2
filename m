From: "Carlos Hernandez" <chernand@yelp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: explicitly incl CXX headers on Darwin
Date: Sun, 06 Jun 2021 10:27:06 +0000
Message-ID: <125933.patch.439fb88380e0@nixpkgs.nixlore.dev>
In-Reply-To: <125933@nixpkgs.nixlore.dev>
References: <125933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125933/commits/439fb88380e0d0af9fbb0f9613963eb41a80cb71
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clang needs to find headers + libraries for compiling with libc++.
On Darwin we will include CXX headers when compiling C.

This closes #124396

(cherry picked from commit 99b351b4bde2d9697b4e9abaa54458dcff1288d1)
---
 pkgs/development/tools/parsing/tree-sitter/grammar.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
index 5ca381e6d2ff..93e1cb3804fb 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammar.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
@@ -1,5 +1,7 @@
 { stdenv
 , tree-sitter
+, libcxx
+, lib
 }:
 
 # Build a parser grammar and put the resulting shared object in `$out/parser`
@@ -27,6 +29,7 @@ stdenv.mkDerivation {
       "${source}/${location}"
   ;
 
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
   buildInputs = [ tree-sitter ];
 
   dontUnpack = true;
