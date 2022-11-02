From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nvim-treesitter: add comment on aliases
Date: Wed, 02 Nov 2022 01:13:18 +0000
Message-ID: <199081.patch.56e160ee612b@nixpkgs.nixlore.dev>
In-Reply-To: <199081@nixpkgs.nixlore.dev>
References: <199081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199081/commits/56e160ee612b3f6ab9fade147742440ecaef84e5
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index cdaba769ff52..2b8ba7616ae6 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -9,6 +9,11 @@ let
 
   generatedDerivations = lib.filterAttrs (_: lib.isDerivation) generatedGrammars;
 
+  # add aliases so grammars from `tree-sitter` are overwritten in `withPlugins`
+  # for example, for ocaml_interface, the following aliases will be added
+  #   ocaml-interface
+  #   tree-sitter-ocaml-interface
+  #   tree-sitter-ocaml_interface
   builtGrammars = generatedGrammars // lib.listToAttrs
     (lib.concatLists (lib.mapAttrsToList
       (k: v:
