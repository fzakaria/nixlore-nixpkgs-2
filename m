From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.Nvim-R: add build for nvimcom
Date: Wed, 22 Dec 2021 23:19:18 +0000
Message-ID: <151850.patch.52d08d5ae211@nixpkgs.nixlore.dev>
In-Reply-To: <151850@nixpkgs.nixlore.dev>
References: <151850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151850/commits/52d08d5ae211ad04edf2f35f2c60dc322654de7e
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix           | 18 ++++++++++
 .../patches/Nvim-R/set-nvimcom-location.patch | 33 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/misc/vim-plugins/patches/Nvim-R/set-nvimcom-location.patch

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 7188186e7e5b..a32c8931fa4a 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -56,6 +56,9 @@
 , CoreFoundation
 , CoreServices
 
+  # Nvim-R
+, rPackages
+
   # nvim-treesitter dependencies
 , tree-sitter
 
@@ -482,6 +485,21 @@ self: super: {
     dontBuild = true;
   });
 
+  Nvim-R = super.Nvim-R.overrideAttrs (old: let
+    nvimcom = rPackages.buildRPackage {
+      name = "nvimcom";
+      src = old.src + "/R/nvimcom";
+    };
+  in{
+    inherit nvimcom;
+    patches = [
+      (substituteAll {
+        src = ./patches/Nvim-R/set-nvimcom-location.patch;
+        inherit nvimcom;
+      })
+    ];
+  });
+
   nvim-spectre = super.nvim-spectre.overrideAttrs (old: {
     dependencies = with self; [ plenary-nvim ];
   });
diff --git a/pkgs/misc/vim-plugins/patches/Nvim-R/set-nvimcom-location.patch b/pkgs/misc/vim-plugins/patches/Nvim-R/set-nvimcom-location.patch
new file mode 100644
index 000000000000..f7b2642a2427
--- /dev/null
+++ b/pkgs/misc/vim-plugins/patches/Nvim-R/set-nvimcom-location.patch
@@ -0,0 +1,33 @@
+From 8c2499d400e5a75257582ba91081cd7ba38ef4cc Mon Sep 17 00:00:00 2001
+From: hqurve <hqurve@outlook.com>
+Date: Wed, 22 Dec 2021 19:02:54 -0400
+Subject: [PATCH] set nvimcom location
+
+---
+ R/common_global.vim | 10 ++++++++++
+ 1 file changed, 10 insertions(+)
+
+diff --git a/R/common_global.vim b/R/common_global.vim
+index 8b8d658..fc7c20e 100644
+--- a/R/common_global.vim
++++ b/R/common_global.vim
+@@ -15,6 +15,16 @@ if exists("s:did_global_stuff")
+ endif
+ let s:did_global_stuff = 1
+ 
++if !exists("g:R_nvimcom_home")
++    let g:R_nvimcom_home = "@nvimcom@/library"
++    " add nvimcom to R library path
++    if $R_LIBS_SITE == ""
++        let $R_LIBS_SITE = "@nvimcom@/library"
++    else
++        let $R_LIBS_SITE = "@nvimcom@/library:" . $R_LIBS_SITE
++    endif
++endif
++
+ if !exists('g:rplugin')
+     " Also in functions.vim
+     let g:rplugin = {'debug_info': {}, 'libs_in_ncs': []}
+-- 
+2.34.0
+
