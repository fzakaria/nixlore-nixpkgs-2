From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: Move dynamic libraries for grammar parsers into lib/
Date: Sun, 07 May 2023 16:36:36 +0000
Message-ID: <230547.patch.0876fcbb4676@nixpkgs.nixlore.dev>
In-Reply-To: <230547@nixpkgs.nixlore.dev>
References: <230547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230547/commits/0876fcbb4676fe900447cf67d1ce4d0fe774e6b8
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version of the code was creating a tree-sitter "grammars"
derivation with all parser's .so file inside the top-level
folder. This is unusual.

Additionally, this prevents other packages from smartly
referencing the parsers. For example, I would expect

  nix-build -E 'with import ./default.nix {};
    pkgs.emacs29.pkgs.withPackages (_:
      [(pkgs.tree-sitter.withPlugins (p: pkgs.tree-sitter.allGrammars))])'

to get an emacs-packages-deps derivation with a lib/ folder and all
parser's .so files there. This would make the

  (add-to-list 'treesit-extra-load-path "$out/lib/")

line in build-support/emacs/wrapper.nix work.
---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 9da09a10e7e4..d09b02c3eeb0 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -93,7 +93,7 @@ let
             name = lib.strings.getName drv;
           in
           {
-            name =
+            name = "lib/" +
               (lib.strings.replaceStrings [ "-" ] [ "_" ]
                 (lib.strings.removePrefix "tree-sitter-"
                   (lib.strings.removeSuffix "-grammar" name)))
