From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.denops-gh-vim: init at 2022-11-15
Date: Thu, 22 Dec 2022 03:32:16 +0000
Message-ID: <207195.patch.ab54d2daf361@nixpkgs.nixlore.dev>
In-Reply-To: <207195@nixpkgs.nixlore.dev>
References: <207195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207195/commits/ab54d2daf361bc422eaf60c6f030bf1bebbddb66
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix  |  6 ++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 36e8fa2a9821..e0adc8da8947 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2309,6 +2309,18 @@ final: prev:
     meta.homepage = "https://github.com/Shougo/denite.nvim/";
   };
 
+  denops-gh-vim = buildVimPluginFrom2Nix {
+    pname = "denops-gh.vim";
+    version = "2022-11-15";
+    src = fetchFromGitHub {
+      owner = "skanehira";
+      repo = "denops-gh.vim";
+      rev = "9d789eb403cc99dceb1b6df3a1e9b3e2f06238bb";
+      sha256 = "01i8zlavb8i3llybc645papa1x9kdfwa2mlwvvmkllqy667r6sd2";
+    };
+    meta.homepage = "https://github.com/skanehira/denops-gh.vim/";
+  };
+
   denops-vim = buildVimPluginFrom2Nix {
     pname = "denops.vim";
     version = "2022-12-13";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 0c206ef2099c..fc2e1d12b075 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -21,6 +21,7 @@
 , fish
 , fzf
 , gawk
+, gh
 , git
 , gnome
 , himalaya
@@ -342,6 +343,11 @@ self: super: {
   denops-vim = super.denops-vim.overrideAttrs (old: {
     dependencies = [ deno ];
   });
+
+  denops-gh-vim = super.denops-gh-vim.overrideAttrs (old: {
+    dependencies = with self; [ denops-vim gh ];
+  });
+
   deoplete-fish = super.deoplete-fish.overrideAttrs (old: {
     dependencies = with self; [ deoplete-nvim vim-fish ];
   });
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 13e6a5e87e2e..5ca80393b2d1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -193,6 +193,7 @@ https://github.com/Raimondi/delimitMate/,,
 https://github.com/neoclide/denite-extra/,,
 https://github.com/neoclide/denite-git/,,
 https://github.com/Shougo/denite.nvim/,,
+https://github.com/skanehira/denops-gh.vim/,HEAD,
 https://github.com/vim-denops/denops.vim/,HEAD,
 https://github.com/Shougo/deol.nvim/,,
 https://github.com/deoplete-plugins/deoplete-clang/,,
