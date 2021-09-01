From: "LavaDesu" <me@lava.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: replace hyphens with underscores in .withPlugins
Date: Wed, 01 Sep 2021 10:58:07 +0000
Message-ID: <136367.patch.46232128d263@nixpkgs.nixlore.dev>
In-Reply-To: <136367@nixpkgs.nixlore.dev>
References: <136367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136367/commits/46232128d2635dcc1852f1bf163412b695d93ff7
X-GitHub-Login: cillynder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvim-treesitter expects underscores instead of hyphens, causing some
grammars not to be recognised
---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 60704fdd780b..0b38d1d8e267 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -90,8 +90,9 @@ let
           in
           {
             name =
-              (lib.strings.removePrefix "tree-sitter-"
-                (lib.strings.removeSuffix "-grammar" name))
+              (lib.strings.replaceStrings ["-"] ["_"]
+                (lib.strings.removePrefix "tree-sitter-"
+                  (lib.strings.removeSuffix "-grammar" name)))
               + stdenv.hostPlatform.extensions.sharedLibrary;
             path = "${drv}/parser";
           }
