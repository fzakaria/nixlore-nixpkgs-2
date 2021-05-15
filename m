From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "lua5_*: tweak linking libraries"
Date: Sat, 15 May 2021 15:01:36 +0000
Message-ID: <123120.patch.919cf33d585b@nixpkgs.nixlore.dev>
In-Reply-To: <123120@nixpkgs.nixlore.dev>
References: <123120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123120/commits/919cf33d585b252df9da86537b75f11691687345
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 539ad4f81140545b60e0d5aba55d36ef02ebebba.

The correct fix here is to fix our addition to the Makefile.
---
 pkgs/development/interpreters/lua-5/interpreter.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index 4c45a3c6bdd9..506f9ca7207a 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -72,8 +72,6 @@ self = stdenv.mkDerivation rec {
   '';
   inherit postConfigure;
 
-  NIX_LDFLAGS = [ "-lm" ] ++ lib.optional (lib.versionOlder luaversion "5.2") "-ldl";
-
   inherit postBuild;
 
   postInstall = ''
@@ -95,7 +93,7 @@ self = stdenv.mkDerivation rec {
     Description: An Extensible Extension Language
     Version: ${version}
     Requires:
-    Libs: -L$out/lib -llua
+    Libs: -L$out/lib -llua -lm
     Cflags: -I$out/include
     EOF
     ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua-${luaversion}.pc"
