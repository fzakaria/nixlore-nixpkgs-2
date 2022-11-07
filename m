From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] tree-sitter: reformulate `withPlugins` with lib.pipe
Date: Mon, 07 Nov 2022 14:16:14 +0000
Message-ID: <200028.patch.a4f7ec941096@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/a4f7ec941096332d7d06038a2bc48a7661fdce41
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So much nicer :w:
---
 .../tools/parsing/tree-sitter/default.nix     | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 5334e8726895..09d8057e0db3 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -82,25 +82,23 @@ let
   # which is equivalent to
   # pkgs.tree-sitter.withPlugins (p: builtins.attrValues p)
   withPlugins = grammarFn:
-    let
-      grammars = grammarFn builtGrammars;
-    in
-    linkFarm "grammars"
+    lib.pipe builtGrammars [
+      grammarFn
       (map
         (drv:
-          let
-            name = lib.strings.getName drv;
-          in
           {
-            name =
-              (lib.strings.replaceStrings [ "-" ] [ "_" ]
-                (lib.strings.removePrefix "tree-sitter-"
-                  (lib.strings.removeSuffix "-grammar" name)))
-              + ".so";
+            name = lib.pipe drv [
+              lib.strings.getName
+              (lib.strings.removeSuffix "-grammar")
+              (lib.strings.removePrefix "tree-sitter-")
+              (lib.strings.replaceStrings [ "-" ] [ "_" ])
+              (name: name + ".so")
+            ];
             path = "${drv}/parser";
           }
-        )
-        grammars);
+        ))
+      (linkFarm "grammars")
+    ];
 
   allGrammars = builtins.attrValues builtGrammars;
 
