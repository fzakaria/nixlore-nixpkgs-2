From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sqlcipher: enable JSON1 extension
Date: Thu, 13 Jan 2022 09:30:52 +0000
Message-ID: <154863.patch.f52d6fb31d3d@nixpkgs.nixlore.dev>
In-Reply-To: <154863@nixpkgs.nixlore.dev>
References: <154863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154863/commits/f52d6fb31d3dde7ce4849de9a14e38d5293da723
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
