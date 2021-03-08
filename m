From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugin.nvim-treesitter: Add withPlugins
Date: Mon, 08 Mar 2021 18:59:04 +0000
Message-ID: <115445.patch.f181454e9f2a@nixpkgs.nixlore.dev>
In-Reply-To: <115445@nixpkgs.nixlore.dev>
References: <115445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115445/commits/f181454e9f2a078f8c2ad596828e362e7ce451c1
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 6ae6a42fac2a..c34f7fc710c3 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -76,6 +76,8 @@
 
   # fruzzy dependency
 , nim
+  # nvim-treesitter
+, tree-sitter
 }:
 
 self: super: {
@@ -334,6 +336,33 @@ self: super: {
     dependencies = with super; [ popfix ];
   });
 
+  # Usage:
+  # pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [ p.tree-sitter-c p.tree-sitter-java ... ])
+  # or for all grammars:
+  # pkgs.vimPlugins.nvim-treesitter.withPlugins (p: builtins.attrValues p)
+  nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {
+    passthru.withPlugins =
+      grammarFn: self.nvim-treesitter.overrideAttrs (_: {
+        postPatch =
+          let
+            grammars = grammarFn tree-sitter.builtGrammars;
+            symLinks = map
+              (drv:
+                let
+                  name = lib.strings.getName drv;
+                  # The plugin expects the parsers to have a specific name, e.g.:
+                  # https://github.com/nvim-treesitter/nvim-treesitter/blob/9d57216c0d94c9823c0d971caeaffb3b261e527e/lua/nvim-treesitter/parsers.lua#L37
+                  linkName = (lib.strings.removePrefix "tree-sitter-" (lib.strings.removeSuffix "-grammar" name)) + stdenv.hostPlatform.extensions.sharedLibrary;
+                in
+                "ln -s ${drv}/parser parser/${linkName}")
+              grammars;
+          in
+          ''
+            ${lib.concatStringsSep "\n" symLinks}
+          '';
+      });
+  });
+
   fzf-vim = super.fzf-vim.overrideAttrs (old: {
     dependencies = [ self.fzfWrapper ];
   });
