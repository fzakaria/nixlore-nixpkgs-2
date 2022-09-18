From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Write test for optional plugins
Date: Sun, 18 Sep 2022 03:30:09 +0000
Message-ID: <191733.patch.d7b1b3784c43@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/d7b1b3784c43accb6554252b90beb32813d1071e
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/tests/default.nix          | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 14b6bdf2e375..b87c77352450 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -11,6 +11,7 @@ let
   inherit (neovimUtils) makeNeovimConfig;
 
   packages.myVimPackage.start = with vimPlugins; [ vim-nix ];
+  packages.myVimPackage.opt = with vimPlugins; [ vim-fugitive ];
 
   plugins = with vimPlugins; [
     {
@@ -222,4 +223,24 @@ rec {
     export HOME=$TMPDIR
     ${nvimWithLuaPackages}/bin/nvim -i NONE --noplugin -es
   '';
+
+  # nixpkgs should install optional packages in the opt folder
+  nvim_with_opt_plug = neovim.override {
+    extraName = "-with-opt-plug";
+    configure.packages.plugins = with pkgs.vimPlugins; {
+      opt = [
+        (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use"; }))
+      ];
+    };
+    configure.customRC = ''
+      packadd base16-vim
+      color base16-tomorrow-night
+      set background=dark
+    '';
+  };
+
+  run_nvim_with_opt_plug = runTest nvim_with_opt_plug ''
+    export HOME=$TMPDIR
+    ${nvim_with_opt_plug}/bin/nvim -i NONE -c 'color base16-tomorrow-night'  +quit! -e
+  '';
 })
