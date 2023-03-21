From: "Jiehong Ma" <email@majiehong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: remove no-op and default compilation flags
Date: Tue, 21 Mar 2023 22:16:24 +0000
Message-ID: <222428.patch.84aee5190289@nixpkgs.nixlore.dev>
In-Reply-To: <222428@nixpkgs.nixlore.dev>
References: <222428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222428/commits/84aee5190289ae0a9fea3e9911a4431b98c6e6e2
X-GitHub-Login: Jiehong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 13 ++++++-------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 981a0c9cebb5..13f71d4d1b8b 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -5,8 +5,7 @@
 
 # uses readline & ncurses for a better interactive experience if set to true
 , interactive ? false
-# TODO: can be removed since 3.36 since it is the default now.
-, enableDeserialize ? false
+, enableRecommended ? false
 }:
 
 let
@@ -39,7 +38,6 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = toString ([
     "-DSQLITE_ENABLE_COLUMN_METADATA"
     "-DSQLITE_ENABLE_DBSTAT_VTAB"
-    "-DSQLITE_ENABLE_JSON1"
     "-DSQLITE_ENABLE_FTS3"
     "-DSQLITE_ENABLE_FTS3_PARENTHESIS"
     "-DSQLITE_ENABLE_FTS3_TOKENIZER"
@@ -52,9 +50,10 @@ stdenv.mkDerivation rec {
     "-DSQLITE_SECURE_DELETE"
     "-DSQLITE_MAX_VARIABLE_NUMBER=250000"
     "-DSQLITE_MAX_EXPR_DEPTH=10000"
-  ] ++ lib.optionals enableDeserialize [
-    # Can be removed in v3.36+, as this will become the default
-    "-DSQLITE_ENABLE_DESERIALIZE"
+  ] ++ lib.optionals enableRecommended [
+    # Some recommended options not activated by default for backward compatibility
+    "-DSQLITE_DQS=0"
+    "-DSQLITE_DEFAULT_FOREIGN_KEYS=1"
   ]);
 
   # Test for features which may not be available at compile time
@@ -94,7 +93,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     changelog = "https://www.sqlite.org/releaselog/${lib.replaceStrings [ "." ] [ "_" ] version}.html";
-    description = "A self-contained, serverless, zero-configuration, transactional SQL database engine";
+    description = "A self-contained, serverless, zero-configuration, transactional SQL database engine ${lib.optionalString interactive "(readline enabled)"}";
     downloadPage = "https://sqlite.org/download.html";
     homepage = "https://www.sqlite.org/";
     license = licenses.publicDomain;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b98217a2e6c3..92f296d8729a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29760,9 +29760,7 @@ with pkgs;
 
   fontpreview = callPackage ../applications/misc/fontpreview { };
 
-  fossil = callPackage ../applications/version-management/fossil {
-    sqlite = sqlite.override { enableDeserialize = true; };
-  };
+  fossil = callPackage ../applications/version-management/fossil { };
 
   freebayes = callPackage ../applications/science/biology/freebayes { };
 
