From: "workflow" <florian.peter@gmx.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-textobj-entire: init at 2018-01-19
Date: Wed, 25 Nov 2020 03:54:39 +0000
Message-ID: <104856.patch.45a12413799d@nixpkgs.nixlore.dev>
In-Reply-To: <104856@nixpkgs.nixlore.dev>
References: <104856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104856/commits/45a12413799db84fe3fa099696cc0d21875b9b8e
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/overrides.nix    |  9 +++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 3 files changed, 22 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 6e070256a526..e248fb43212d 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -8034,6 +8034,18 @@ let
     meta.homepage = "https://github.com/glts/vim-textobj-comment/";
   };
 
+  vim-textobj-entire = buildVimPluginFrom2Nix {
+    pname = "vim-textobj-entire";
+    version = "2018-01-19";
+    src = fetchFromGitHub {
+      owner = "kana";
+      repo = "vim-textobj-entire";
+      rev = "64a856c9dff3425ed8a863b9ec0a21dbaee6fb3a";
+      sha256 = "0kv0s85wbcxn9hrvml4hdzbpf49b1wwr3nk6gsz3p5rvfs6fbvmm";
+    };
+    meta.homepage = "https://github.com/kana/vim-textobj-entire/";
+  };
+
   vim-textobj-function = buildVimPluginFrom2Nix {
     pname = "vim-textobj-function";
     version = "2014-05-03";
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index cacbbde1d2da..4e0c32aad54f 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -787,6 +787,15 @@ self: super: {
     meta.platforms = lib.platforms.all;
   });
 
+  vim-textobj-entire = super.vim-textobj-entire.overrideAttrs(old: {
+    dependencies = with super; [ vim-textobj-user ];
+    meta = {
+      description = "Text objects to select the entire buffer";
+      homepage = "https://www.vim.org/scripts/script.php?script_id=2610";
+      maintainers = with lib.maintainers; [ farlion ];
+    };
+  });
+
 } // (
   let
     nodePackageNames = [
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index f180ba419f3d..26c370e145f9 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -260,6 +260,7 @@ kana/vim-niceblock
 kana/vim-operator-replace
 kana/vim-operator-user
 kana/vim-tabpagecd
+kana/vim-textobj-entire
 kana/vim-textobj-function
 kana/vim-textobj-user
 kassio/neoterm
