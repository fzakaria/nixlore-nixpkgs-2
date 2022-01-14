From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sqlcipher: sync flags with sqlite
Date: Fri, 14 Jan 2022 13:07:00 +0000
Message-ID: <155006.patch.362665d2fed6@nixpkgs.nixlore.dev>
In-Reply-To: <155006@nixpkgs.nixlore.dev>
References: <155006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155006/commits/362665d2fed6530b7b8b320dc93c70169d27a272
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6988feaac2829ad8c3f56d4138091a07a36befd)
---
 .../libraries/sqlcipher/default.nix           | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/sqlcipher/default.nix b/pkgs/development/libraries/sqlcipher/default.nix
index 86521176a44e..7bce30f9a1cc 100644
--- a/pkgs/development/libraries/sqlcipher/default.nix
+++ b/pkgs/development/libraries/sqlcipher/default.nix
@@ -21,11 +21,25 @@ stdenv.mkDerivation rec {
   ];
 
   CFLAGS = [
-    "-DSQLITE_ENABLE_COLUMN_METADATA=1"
-    "-DSQLITE_ENABLE_JSON1=1"
-    "-DSQLITE_ENABLE_UNLOCK_NOTIFY=1"
+    # Keep these in sync with ../sqlite/default.nix
+    "-DSQLITE_ENABLE_COLUMN_METADATA"
+    "-DSQLITE_ENABLE_DBSTAT_VTAB"
+    "-DSQLITE_ENABLE_JSON1"
+    "-DSQLITE_ENABLE_FTS3"
+    "-DSQLITE_ENABLE_FTS3_PARENTHESIS"
+    "-DSQLITE_ENABLE_FTS3_TOKENIZER"
+    "-DSQLITE_ENABLE_FTS4"
+    "-DSQLITE_ENABLE_FTS5"
+    "-DSQLITE_ENABLE_RTREE"
+    "-DSQLITE_ENABLE_STMT_SCANSTATUS"
+    "-DSQLITE_ENABLE_UNLOCK_NOTIFY"
+    "-DSQLITE_SOUNDEX"
+    "-DSQLITE_SECURE_DELETE"
+    "-DSQLITE_MAX_VARIABLE_NUMBER=250000"
+    "-DSQLITE_MAX_EXPR_DEPTH=10000"
+
+    # Additional flags for sqlcipher
     "-DSQLITE_HAS_CODEC"
-    "-DSQLITE_SECURE_DELETE=1"
   ];
 
   BUILD_CC = "$(CC_FOR_BUILD)";
