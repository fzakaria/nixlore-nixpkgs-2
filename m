From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/35] zlib: fix dylib glob
Date: Mon, 25 Oct 2021 13:45:00 +0000
Message-ID: <142860.patch.8683fe8e85d8@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/8683fe8e85d803cfcc6acc2239e4130e2bd3c6e7
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 90ddc8f162a0..239d40795c32 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (rec {
     # Darwin; others time it installs as a .dylib.  I haven't yet figured out
     # what causes this difference.
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for file in $out/lib/*.dylib* ; do
+    for file in $out/lib/*.dylib ; do
       ${stdenv.cc.bintools.targetPrefix}install_name_tool -id "$file" $file
     done
   ''
