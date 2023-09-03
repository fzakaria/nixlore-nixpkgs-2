From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] postgresql: move include directory to dev output
Date: Sun, 03 Sep 2023 15:34:54 +0000
Message-ID: <253149.patch.4c3d39aed275@nixpkgs.nixlore.dev>
In-Reply-To: <253149@nixpkgs.nixlore.dev>
References: <253149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253149/commits/4c3d39aed27550a7abcc76bc194d2bd45b3bba28
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it is no longer a runtime dependency
---
 pkgs/servers/sql/postgresql/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 0074c6fd6f0ad..2c8a84670addf 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -46,7 +46,7 @@ let
 
     hardeningEnable = lib.optionals (!stdenv'.cc.isClang) [ "pie" ];
 
-    outputs = [ "out" "lib" "doc" "man" ];
+    outputs = [ "out" "lib" "dev" "doc" "man" ];
     setOutputFlags = false; # $out retains configureFlags :-/
 
     buildInputs = [
@@ -145,6 +145,8 @@ let
 
     postInstall =
       ''
+        moveToOutput "bin/pg_config" "$dev"
+
         moveToOutput "lib/pgxs" "$out" # looks strange, but not deleting it
         moveToOutput "lib/libpgcommon*.a" "$out"
         moveToOutput "lib/libpgport*.a" "$out"
