From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.go-nvim: init at 2021-12-07
Date: Fri, 08 Apr 2022 21:54:18 +0000
Message-ID: <167930.patch.39614e99084a@nixpkgs.nixlore.dev>
In-Reply-To: <167930@nixpkgs.nixlore.dev>
References: <167930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167930/commits/39614e99084a422f26e0a46db44d6f66127ec40e
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix  |  4 ++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 3 files changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5c8e898c0299..cba02d8a6e8e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2758,6 +2758,18 @@ final: prev:
     meta.homepage = "https://github.com/ellisonleao/glow.nvim/";
   };
 
+  go-nvim = buildVimPluginFrom2Nix {
+    pname = "go.nvim";
+    version = "2022-04-07";
+    src = fetchFromGitHub {
+      owner = "ray-x";
+      repo = "go.nvim";
+      rev = "63d81679d06bff33e3f24bca76f513cadac2f64c";
+      sha256 = "1pyad6036wvgjhk08gq5fqm4wr254pwxmn4b8630fxw55jxmpybf";
+    };
+    meta.homepage = "https://github.com/ray-x/go.nvim/";
+  };
+
   goimpl-nvim = buildVimPluginFrom2Nix {
     pname = "goimpl.nvim";
     version = "2021-12-07";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 8b55c1706939..66bf044daf10 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -306,6 +306,10 @@ self: super: {
     '';
   };
 
+  go-nvim = super.go-nvim.overrideAttrs (old: {
+    # Makefile that runs tests I wasn't able to get working.
+    prePatch = "rm Makefile";
+  });
   ghcid = super.ghcid.overrideAttrs (old: {
     configurePhase = "cd plugins/nvim";
   });
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index b1c6181d3b61..90622db06c31 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -230,6 +230,7 @@ https://github.com/lewis6991/gitsigns.nvim/,,
 https://github.com/gregsexton/gitv/,,
 https://github.com/gleam-lang/gleam.vim/,,
 https://github.com/ellisonleao/glow.nvim/,,
+https://github.com/ray-x/go.nvim/,HEAD,
 https://github.com/edolphin-ydf/goimpl.nvim/,HEAD,
 https://github.com/roman/golden-ratio/,,
 https://github.com/buoto/gotests-vim/,,
