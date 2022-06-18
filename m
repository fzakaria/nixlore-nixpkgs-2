From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup
Date: Sat, 18 Jun 2022 19:27:53 +0000
Message-ID: <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
In-Reply-To: <178180@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180/commits/eff864d5806758362356b057e54006a57e39cf08
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/build-neovim-plugin.nix         | 14 +++++---------
 pkgs/applications/editors/neovim/utils.nix         |  4 ++--
 pkgs/applications/editors/vim/plugins/default.nix  |  3 +--
 .../applications/editors/vim/plugins/vim-utils.nix | 14 ++++++--------
 4 files changed, 14 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
index 9edafef8f516..cb69b5ecacdb 100644
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
@@ -10,19 +10,17 @@ let
   normalizeName = lib.replaceStrings [ "." ] [ "-" ];
 in
 
-rec {
   # function to create vim plugin from lua packages that are already packaged in
   # luaPackages
-  buildNeovimPluginFrom2Nix = attrs@{
+  {
     # the lua attribute name that matches this vim plugin. Both should be equal
     # in the majority of cases but we make it possible to have different attribute names
     luaAttr ? (normalizeName attrs.pname)
     , ...
-  }:
+  }@attrs:
     let
-      hasMatch = builtins.hasAttr luaAttr lua51Packages;
-      drv = lua51Packages.${luaAttr};
-      luaDrv = lua51Packages.lib.overrideLuarocks drv (drv: {
+      originalLuaDrv = lua51Packages.${luaAttr};
+      luaDrv = lua51Packages.lib.overrideLuarocks originalLuaDrv (drv: {
         extraConfig = ''
           -- to create a flat hierarchy
           lua_modules_path = "lua"
@@ -33,7 +31,5 @@ rec {
             lua51Packages.luarocksMoveDataFolder
           ];
         }));
-
     in
-      finalDrv;
-}
+      finalDrv
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 97ddfd76db8e..16b19f63d2d3 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -187,8 +187,8 @@ in
   inherit makeNeovimConfig;
   inherit legacyWrapper;
 
-  inherit (callPackage ./build-neovim-plugin.nix {
+  buildNeovimPluginFrom2Nix = callPackage ./build-neovim-plugin.nix {
     inherit (vimUtils) buildVimPluginFrom2Nix toVimPlugin;
     inherit buildLuarocksPackage;
-  }) buildNeovimPluginFrom2Nix;
+  };
 }
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 9c46cb358f7c..17e03b7dd76d 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -11,8 +11,7 @@ let
 
   inherit (lib) extends;
 
-  initialPackages = self: {
-  };
+  initialPackages = self: { };
 
   plugins = callPackage ./generated.nix {
     inherit buildVimPluginFrom2Nix;
diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
index edb1fe6402de..4c6bb5d0da0f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -205,9 +205,6 @@ let
       ln -sf ${plugin}/${rtpPath} $out/pack/${packageName}/${dir}/${lib.getName plugin}
     '';
 
-    link = pluginPath: if hasLuaModule pluginPath
-      then linkLuaPlugin pluginPath
-      else linkVimlPlugin pluginPath;
 
     packageLinks = packageName: {start ? [], opt ? []}:
     let
@@ -225,9 +222,9 @@ let
       [ "mkdir -p $out/pack/${packageName}/start" ]
       # To avoid confusion, even dependencies of optional plugins are added
       # to `start` (except if they are explicitly listed as optional plugins).
-      ++ (builtins.map (x: link x packageName "start") allPlugins)
+      ++ (builtins.map (x: linkVimlPlugin x packageName "start") allPlugins)
       ++ ["mkdir -p $out/pack/${packageName}/opt"]
-      ++ (builtins.map (x: link x packageName "opt") opt)
+      ++ (builtins.map (x: linkVimlPlugin x packageName "opt") opt)
       # Assemble all python3 dependencies into a single `site-packages` to avoid doing recursive dependency collection
       # for each plugin.
       # This directory is only for python import search path, and will not slow down the startup time.
@@ -290,14 +287,14 @@ let
       /* vim-plug is an extremely popular vim plugin manager.
       */
       plugImpl =
-      (''
+      ''
         source ${vimPlugins.vim-plug.rtp}/plug.vim
         silent! call plug#begin('/dev/null')
 
         '' + (lib.concatMapStringsSep "\n" (pkg: "Plug '${pkg.rtp}'") plug.plugins) + ''
 
         call plug#end()
-      '');
+      '';
 
       /*
        vim-addon-manager = VAM
@@ -533,7 +530,8 @@ rec {
     } ./neovim-require-check-hook.sh) {};
 
   inherit (import ./build-vim-plugin.nix {
-    inherit lib stdenv rtpPath vim vimGenDocHook vimCommandCheckHook neovimRequireCheckHook;
+    inherit lib stdenv rtpPath vim vimGenDocHook
+      toVimPlugin vimCommandCheckHook neovimRequireCheckHook;
   }) buildVimPlugin buildVimPluginFrom2Nix;
 
 
