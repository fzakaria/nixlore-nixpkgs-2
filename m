From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sqlcipher: enable JSON1 extension
Date: Fri, 14 Jan 2022 13:06:59 +0000
Message-ID: <155006.patch.85d6a7f6a7cf@nixpkgs.nixlore.dev>
In-Reply-To: <155006@nixpkgs.nixlore.dev>
References: <155006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155006/commits/85d6a7f6a7cfdaa9c4af8bb94905fbed4d70cd54
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f52d6fb31d3dde7ce4849de9a14e38d5293da723)
---
 pkgs/development/libraries/sqlcipher/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlcipher/default.nix b/pkgs/development/libraries/sqlcipher/default.nix
index cbac792e44e6..86521176a44e 100644
--- a/pkgs/development/libraries/sqlcipher/default.nix
+++ b/pkgs/development/libraries/sqlcipher/default.nix
@@ -22,9 +22,10 @@ stdenv.mkDerivation rec {
 
   CFLAGS = [
     "-DSQLITE_ENABLE_COLUMN_METADATA=1"
-    "-DSQLITE_SECURE_DELETE=1"
+    "-DSQLITE_ENABLE_JSON1=1"
     "-DSQLITE_ENABLE_UNLOCK_NOTIFY=1"
     "-DSQLITE_HAS_CODEC"
+    "-DSQLITE_SECURE_DELETE=1"
   ];
 
   BUILD_CC = "$(CC_FOR_BUILD)";
