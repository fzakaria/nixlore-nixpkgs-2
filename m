From: "Mayeul d'Avezac" <2745737+mdavezac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesitter grammars: on darwin should use .so suffix
Date: Sat, 05 Feb 2022 17:03:06 +0000
Message-ID: <158261.patch.ae6bb2fcf816@nixpkgs.nixlore.dev>
In-Reply-To: <158261@nixpkgs.nixlore.dev>
References: <158261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158261/commits/ae6bb2fcf8166424b36308e8ac4e696dac6147b9
X-GitHub-Login: mdavezac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The files are compiled with -shared rather than  -dynamiclib and are
BUNDLE.
---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index dfed3c91bc5e..1e9cf0f20a9b 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -95,7 +95,7 @@ let
               (lib.strings.replaceStrings [ "-" ] [ "_" ]
                 (lib.strings.removePrefix "tree-sitter-"
                   (lib.strings.removeSuffix "-grammar" name)))
-              + stdenv.hostPlatform.extensions.sharedLibrary;
+              + ".so";
             path = "${drv}/parser";
           }
         )
