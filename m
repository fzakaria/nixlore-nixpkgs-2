From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] neovim: refactor of follow up of rebuild
Date: Thu, 28 Sep 2023 22:40:32 +0000
Message-ID: <257924.patch.c9143e127678@nixpkgs.nixlore.dev>
In-Reply-To: <257924@nixpkgs.nixlore.dev>
References: <257924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257924/commits/c9143e127678665fc41d3dedc18b87c71a567fb6
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/wrapper.nix | 58 ++++++++++++++------
 1 file changed, 40 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 62357f46df87..7a8a7c80c742 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -1,4 +1,7 @@
 { stdenv, symlinkJoin, lib, makeWrapper
+, bundlerEnv
+, ruby
+, nodejs
 , writeText
 , nodePackages
 , python3
@@ -15,12 +18,14 @@ neovim-unwrapped:
 let
   wrapper = {
       extraName ? ""
-    # should contain all args but the binary. Can be either a string or list
+    # passed as args but the binary. Can be either a string or list
     , wrapperArgs ? []
     # a limited RC script used only to generate the manifest for remote plugins
     , manifestRc ? null
     , withPython2 ? false
-    , withPython3 ? true,  python3Env ? python3
+    , withPython3 ? true
+    # TODO deprecate
+    , python3Env ? python3
     , withNodeJs ? false
     , withPerl ? false
     , rubyEnv ? null
@@ -33,8 +38,8 @@ let
     # (e.g., in ~/.config/init.vim or project/.nvimrc)
     , wrapRc ? true
     , neovimRcContent ? ""
-    # entry to load in packpath
-    # , packpathDirs
+    /* the function you would have passed to lua.withPackages */
+    , extraLuaPackages ? (_: [])
 
     , plugins ? []
 
@@ -76,18 +81,6 @@ let
 
     wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
 
-    # "--add-flags" (lib.escapeShellArgs flags)
-    # wrapper args used both when generating the manifest and in the final neovim executable
-    commonWrapperArgs =
-      # vim accepts a limited number of commands so we join them all
-          [
-            "--add-flags" ''--cmd "lua ${finalAttrs.providerLuaRc}"''
-            # (lib.intersperse "|" hostProviderViml)
-          ] ++ lib.optionals (packpathDirs.myNeovimPackages.start != [] || packpathDirs.myNeovimPackages.opt != []) [
-            "--add-flags" ''--cmd "set packpath^=${vimUtils.packDir packpathDirs}"''
-            "--add-flags" ''--cmd "set rtp^=${vimUtils.packDir packpathDirs}"''
-          ]
-          ;
     # If configure != {}, we can't generate the rplugin.vim file with e.g
     # NVIM_SYSTEM_RPLUGIN_MANIFEST *and* NVIM_RPLUGIN_MANIFEST env vars set in
     # the wrapper. That's why only when configure != {} (tested both here and
@@ -102,10 +95,39 @@ let
       ;
 
     perlEnv = perl.withPackages (p: [ p.NeovimExt p.Appcpanminus ]);
+
+    # finalAttrs.
+    luaEnv = neovim-unwrapped.lua.withPackages(extraLuaPackages);
+
+    ## Here we calculate all of the arguments to the 1st call of `makeWrapper`
+    # We start with the executable itself NOTE we call this variable "initial"
+    # because if configure != {} we need to call makeWrapper twice, in order to
+    # avoid double wrapping, see comment near finalMakeWrapperArgs
+    generatedWrapperArgs =
+        let
+          binPath = lib.makeBinPath (lib.optionals finalAttrs.withRuby [ rubyEnv ]
+            ++ lib.optionals finalAttrs.withNodeJs [ nodejs ]);
   in
-  assert withPython2 -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
+        [
+          "--inherit-argv0"
+        ] ++ lib.optionals finalAttrs.withRuby [
+          "--set" "GEM_HOME" "${rubyEnv}/${rubyEnv.ruby.gemPath}"
+        ] ++ lib.optionals (binPath != "") [
+          "--suffix" "PATH" ":" binPath
+        ] ++ lib.optionals (luaEnv != null) [
+          "--prefix" "LUA_PATH" ";" (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
+          "--prefix" "LUA_CPATH" ";" (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
+        ]
+        ;
+
+    commonWrapperArgs = generatedWrapperArgs
+          ++ lib.optionals (packpathDirs.myNeovimPackages.start != [] || packpathDirs.myNeovimPackages.opt != []) [
+            "--add-flags" ''--cmd "set packpath^=${vimUtils.packDir packpathDirs}"''
+            "--add-flags" ''--cmd "set rtp^=${vimUtils.packDir packpathDirs}"''
+          ]
+          ;
 
-  stdenv.mkDerivation (finalAttrs: {
+    in {
       name = "neovim-${lib.getVersion neovim-unwrapped}${extraName}";
 
       inherit plugins;
