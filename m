From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.nvim-treesitter.grammarPlugins: init
Date: Thu, 13 Apr 2023 00:08:33 +0000
Message-ID: <225952.patch.9601701f69d3@nixpkgs.nixlore.dev>
In-Reply-To: <225952@nixpkgs.nixlore.dev>
References: <225952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225952/commits/9601701f69d349c66faa79b83c98777c103e5716
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 4730ca5ddc4f..39a55ca994f7 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -41,7 +41,7 @@ let
       ];
     in
 
-    runCommand "nvim-treesitter-${name}-grammar" { } ''
+    runCommand "nvim-treesitter-grammar-${name}" { } ''
       mkdir -p $out/parser
       ln -s ${grammar}/parser $out/parser/${name}.so
     '';
@@ -69,6 +69,8 @@ in
   passthru = {
     inherit builtGrammars allGrammars grammarToPlugin withPlugins withAllGrammars;
 
+    grammarPlugins = lib.mapAttrs (_: grammarToPlugin) generatedDerivations;
+
     tests.check-queries =
       let
         nvimWithAllGrammars = neovim.override {
