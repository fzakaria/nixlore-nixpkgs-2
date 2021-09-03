From: "Matthieu Coudron" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Apply suggestions from code review
Date: Fri, 03 Sep 2021 18:14:39 +0000
Message-ID: <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
In-Reply-To: <136615@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615/commits/496b8abf789b891f5355ea2265416e5121855308
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/vis/default.nix           | 2 +-
 pkgs/development/interpreters/lua-5/interpreter.nix | 3 ++-
 pkgs/development/lua-modules/lib.nix                | 2 +-
 pkgs/servers/xmpp/prosody/default.nix               | 4 ++--
 pkgs/top-level/lua-packages.nix                     | 2 +-
 5 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vis/default.nix b/pkgs/applications/editors/vis/default.nix
index 2bafbce8be5f..a658f95ac014 100644
--- a/pkgs/applications/editors/vis/default.nix
+++ b/pkgs/applications/editors/vis/default.nix
@@ -4,7 +4,7 @@
 }:
 
 let
-  luaEnv = lua.withPackages(ps: [ps.lpeg]);
+  luaEnv = lua.withPackages(ps: [ ps.lpeg ]);
 in
 stdenv.mkDerivation rec {
   pname = "vis";
diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index c6b4f478f633..a780e6ba49f1 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -12,7 +12,8 @@
 }:
 let
   luaPackages = callPackage ../../lua-modules {
-    lua=self; overrides=packageOverrides;
+    lua = self;
+    overrides = packageOverrides;
   };
 
 plat = if stdenv.isLinux then "linux"
diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
index 0180897f77a6..9c31f9a5c53c 100644
--- a/pkgs/development/lua-modules/lib.nix
+++ b/pkgs/development/lua-modules/lib.nix
@@ -55,7 +55,7 @@ rec {
   toLuaModule = drv:
     drv.overrideAttrs( oldAttrs: {
       # Use passthru in order to prevent rebuilds when possible.
-      passthru = (oldAttrs.passthru or {})// {
+      passthru = (oldAttrs.passthru or {}) // {
         luaModule = lua;
         requiredLuaModules = requiredLuaModules drv.propagatedBuildInputs;
       };
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index ac4939c14990..773632328a05 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -2,7 +2,7 @@
 , lua
 , nixosTests
 , withLibevent ? true
-, withDBI ? true, luadbi ? null
+, withDBI ? true
 # use withExtraLibs to add additional dependencies of community modules
 , withExtraLibs ? [ ]
 , withOnlyInstalledCommunityModules ? [ ]
@@ -12,7 +12,7 @@ with lib;
 
 
 let
-  luaEnv = lua.withPackages(p: with p;[
+  luaEnv = lua.withPackages(p: with p; [
       luasocket luasec luaexpat luafilesystem luabitop luadbi-sqlite3
     ]
     ++ lib.optional withLibevent p.luaevent
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 359c8980e73b..80f71dc1942e 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -107,7 +107,7 @@ in
     };
   };
 
-  vicious = toLuaModule( stdenv.mkDerivation rec {
+  vicious = luaLib.toLuaModule( stdenv.mkDerivation rec {
     pname = "vicious";
     version = "2.5.0";
 
