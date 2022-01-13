From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sqlcipher: grab CFLAGS from sqlite
Date: Thu, 13 Jan 2022 09:30:54 +0000
Message-ID: <154863.patch.3fc8be277da9@nixpkgs.nixlore.dev>
In-Reply-To: <154863@nixpkgs.nixlore.dev>
References: <154863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154863/commits/3fc8be277da9ef16fded052863df1d336176ca54
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../libraries/sqlcipher/default.nix           | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/sqlcipher/default.nix b/pkgs/development/libraries/sqlcipher/default.nix
index 7bce30f9a1cc..353347215663 100644
--- a/pkgs/development/libraries/sqlcipher/default.nix
+++ b/pkgs/development/libraries/sqlcipher/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, openssl, tcl, installShellFiles, buildPackages, readline, ncurses, zlib }:
+{ stdenv, lib, fetchFromGitHub, openssl, tcl, installShellFiles, buildPackages, readline, ncurses, zlib, sqlite }:
 
 stdenv.mkDerivation rec {
   pname = "sqlcipher";
@@ -21,24 +21,8 @@ stdenv.mkDerivation rec {
   ];
 
   CFLAGS = [
-    # Keep these in sync with ../sqlite/default.nix
-    "-DSQLITE_ENABLE_COLUMN_METADATA"
-    "-DSQLITE_ENABLE_DBSTAT_VTAB"
-    "-DSQLITE_ENABLE_JSON1"
-    "-DSQLITE_ENABLE_FTS3"
-    "-DSQLITE_ENABLE_FTS3_PARENTHESIS"
-    "-DSQLITE_ENABLE_FTS3_TOKENIZER"
-    "-DSQLITE_ENABLE_FTS4"
-    "-DSQLITE_ENABLE_FTS5"
-    "-DSQLITE_ENABLE_RTREE"
-    "-DSQLITE_ENABLE_STMT_SCANSTATUS"
-    "-DSQLITE_ENABLE_UNLOCK_NOTIFY"
-    "-DSQLITE_SOUNDEX"
-    "-DSQLITE_SECURE_DELETE"
-    "-DSQLITE_MAX_VARIABLE_NUMBER=250000"
-    "-DSQLITE_MAX_EXPR_DEPTH=10000"
-
-    # Additional flags for sqlcipher
+    # We want feature parity with sqlite
+    sqlite.NIX_CFLAGS_COMPILE
     "-DSQLITE_HAS_CODEC"
   ];
 
