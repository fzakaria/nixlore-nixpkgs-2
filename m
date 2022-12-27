From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] neovim.tests: format
Date: Tue, 27 Dec 2022 21:55:37 +0000
Message-ID: <208029.patch.7c0fec51d432@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029/commits/7c0fec51d4328009f5a2d3fcb595b4eee0f2bac2
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/tests/default.nix          | 69 +++++++++----------
 1 file changed, 34 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 29749c35db1f..9de30f313f12 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -1,6 +1,12 @@
 # run tests by building `neovim.tests`
-{ vimUtils, writeText, neovim, vimPlugins
-, lib, fetchFromGitHub, neovimUtils, wrapNeovimUnstable
+{ vimUtils
+, writeText
+, neovim
+, vimPlugins
+, lib
+, fetchFromGitHub
+, neovimUtils
+, wrapNeovimUnstable
 , neovim-unwrapped
 , fetchFromGitLab
 , runCommandLocal
@@ -9,8 +15,6 @@
 let
   inherit (neovimUtils) makeNeovimConfig;
 
-  packages.myVimPackage.start = with vimPlugins; [ vim-nix ];
-
   plugins = with vimPlugins; [
     {
       plugin = vim-obsession;
@@ -47,13 +51,6 @@ let
 
   nvimAutoDisableWrap = makeNeovimConfig { };
 
-  nvimConfDontWrap = makeNeovimConfig {
-    inherit plugins;
-    customRC = ''
-      " just a comment
-    '';
-  };
-
   wrapNeovim2 = suffix: config:
     wrapNeovimUnstable neovim-unwrapped (config // {
       extraName = suffix;
@@ -68,7 +65,7 @@ let
 
   # this plugin checks that it's ftplugin/vim.tex is loaded before $VIMRUNTIME/ftplugin/vim.tex
   # the answer is store in `plugin_was_loaded_too_late` in the cwd
-  texFtplugin = (pkgs.runCommandLocal "tex-ftplugin" {} ''
+  texFtplugin = (pkgs.runCommandLocal "tex-ftplugin" { } ''
     mkdir -p $out/ftplugin
     echo 'call system("echo ". exists("b:did_ftplugin") . " > plugin_was_loaded_too_late")' > $out/ftplugin/tex.vim
     echo ':q!' >> $out/ftplugin/tex.vim
@@ -77,20 +74,22 @@ let
 
   # neovim-drv must be a wrapped neovim
   runTest = neovim-drv: buildCommand:
-    runCommandLocal "test-${neovim-drv.name}" ({
-      nativeBuildInputs = [ ];
-      meta.platforms = neovim-drv.meta.platforms;
-    }) (''
+    runCommandLocal "test-${neovim-drv.name}"
+      {
+        nativeBuildInputs = [ ];
+        meta.platforms = neovim-drv.meta.platforms;
+      } ''
       source ${nmt}/bash-lib/assertions.sh
       vimrc="${writeText "init.vim" neovim-drv.initRc}"
       vimrcGeneric="$out/patched.vim"
       mkdir $out
       ${pkgs.perl}/bin/perl -pe "s|\Q$NIX_STORE\E/[a-z0-9]{32}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" < "$vimrc" > "$vimrcGeneric"
-    '' + buildCommand);
+      ${buildCommand}
+    '';
 
 in
-  pkgs.recurseIntoAttrs (
-rec {
+
+pkgs.recurseIntoAttrs rec {
   vim_empty_config = vimUtils.vimrcFile { beforePlugins = ""; customRC = ""; };
 
   ### neovim tests
@@ -98,9 +97,9 @@ rec {
   nvim_with_plugins = wrapNeovim2 "-with-plugins" nvimConfNix;
 
   singlelinesconfig = runTest (wrapNeovim2 "-single-lines" nvimConfSingleLines) ''
-      assertFileContent \
-        "$vimrcGeneric" \
-        "${./init-single-lines.vim}"
+    assertFileContent \
+      "$vimrcGeneric" \
+      "${./init-single-lines.vim}"
   '';
 
   nvim_via_override = neovim.override {
@@ -123,7 +122,7 @@ rec {
     extraName = "-with-plug";
     configure.packages.plugins = with pkgs.vimPlugins; {
       start = [
-        (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use"; }))
+        (base16-vim.overrideAttrs (old: { pname = old.pname + "-unique-for-tests-please-dont-use"; }))
       ];
     };
     configure.customRC = ''
@@ -159,7 +158,7 @@ rec {
 
   # check that the vim-doc hook correctly generates the tag
   # we know for a fact packer has a doc folder
-  checkForTags = vimPlugins.packer-nvim.overrideAttrs(oldAttrs: {
+  checkForTags = vimPlugins.packer-nvim.overrideAttrs (oldAttrs: {
     doInstallCheck = true;
     installCheckPhase = ''
       [ -f $out/doc/tags ]
@@ -179,25 +178,25 @@ rec {
   });
 
   force-nowrap = runTest nvimDontWrap ''
-      ! grep -F -- ' -u' ${nvimDontWrap}/bin/nvim
+    ! grep -F -- ' -u' ${nvimDontWrap}/bin/nvim
   '';
 
   nvim_via_override-test = runTest nvim_via_override ''
-      assertFileContent \
-        "$vimrcGeneric" \
-        "${./init-override.vim}"
+    assertFileContent \
+      "$vimrcGeneric" \
+      "${./init-override.vim}"
   '';
 
 
   checkAliases = runTest nvim_with_aliases ''
-      folder=${nvim_with_aliases}/bin
-      assertFileExists "$folder/vi"
-      assertFileExists "$folder/vim"
+    folder=${nvim_with_aliases}/bin
+    assertFileExists "$folder/vi"
+    assertFileExists "$folder/vim"
   '';
 
   # having no RC generated should autodisable init.vim wrapping
   nvim_autowrap = runTest nvim_via_override ''
-      ! grep "-u" ${nvimShouldntWrap}/bin/nvim
+    ! grep "-u" ${nvimShouldntWrap}/bin/nvim
   '';
 
 
@@ -211,7 +210,7 @@ rec {
   };
 
   nvimWithLuaPackages = wrapNeovim2 "-with-lua-packages" (makeNeovimConfig {
-    extraLuaPackages = ps: [ps.mpack];
+    extraLuaPackages = ps: [ ps.mpack ];
     customRC = ''
       lua require("mpack")
     '';
@@ -227,7 +226,7 @@ rec {
     extraName = "-with-opt-plugin";
     configure.packages.opt-plugins = with pkgs.vimPlugins; {
       opt = [
-        (dashboard-nvim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
+        (dashboard-nvim.overrideAttrs (old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
       ];
     };
     configure.customRC = ''
@@ -261,4 +260,4 @@ rec {
     export HOME=$TMPDIR
     ${nvim_with_opt_plugin}/bin/nvim -i NONE +quit! -e
   '';
-})
+}
