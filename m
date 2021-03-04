From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugin.nvim-treesitter: Add tree-sitter parsers
Date: Thu, 04 Mar 2021 12:20:32 +0000
Message-ID: <115071.patch.5c58d59493a7@nixpkgs.nixlore.dev>
In-Reply-To: <115071@nixpkgs.nixlore.dev>
References: <115071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115071/commits/5c58d59493a7871a73993c17c7091ac09aa699f5
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 6ae6a42fac2a..ccbd96616783 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -76,6 +76,9 @@
 
   # fruzzy dependency
 , nim
+
+  # nvim-treesitter dependency
+, tree-sitter
 }:
 
 self: super: {
@@ -334,6 +337,13 @@ self: super: {
     dependencies = with super; [ popfix ];
   });
 
+  nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {
+    postPatch = ''
+      rm -rf parser
+      ln -s ${tree-sitter.allGrammars} parser
+    '';
+  });
+
   fzf-vim = super.fzf-vim.overrideAttrs (old: {
     dependencies = [ self.fzfWrapper ];
   });
