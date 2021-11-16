From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua-5: minor formatting cleanup
Date: Tue, 16 Nov 2021 18:24:57 +0000
Message-ID: <146286.patch.3c1791ad1327@nixpkgs.nixlore.dev>
In-Reply-To: <146286@nixpkgs.nixlore.dev>
References: <146286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146286/commits/3c1791ad132709c72d0b76f76c657f659efaf456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/lua-5/build-lua-package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index ff93e842eeae..572701244bad 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -82,9 +82,7 @@ let
   luarocks_content = let
     generatedConfig = lua.pkgs.lib.generateLuarocksConfig {
       externalDeps = externalDeps ++ externalDepsGenerated;
-      inherit extraVariables;
-      inherit rocksSubdir;
-      inherit requiredLuaRocks;
+      inherit extraVariables rocksSubdir requiredLuaRocks;
     };
     in
       ''
@@ -191,9 +189,8 @@ builtins.removeAttrs attrs ["disabled" "checkInputs" "externalDeps" "extraVariab
   '';
 
   passthru = {
-    inherit lua; # The lua interpreter
-    inherit externalDeps;
-    inherit luarocks_content;
+    # The lua interpreter
+    inherit lua externalDeps luarocks_content;
   } // passthru;
 
   meta = {
