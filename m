From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] tree-sitter: remove support for the extraGrammars attribute
Date: Mon, 07 Nov 2022 14:16:15 +0000
Message-ID: <200028.patch.9532452c6233@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/9532452c6233de875e051c8880d6e07c4c141e2e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This argument was extremely underspecified and hacked into the rest of
the code. I’d rather remove it for now and re-do support later if
necessary.

Ideally we’d expose the building blocks in a defined & documented
fashion.
---
 .../tools/parsing/tree-sitter/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 09d8057e0db3..306d697ead2e 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -20,9 +20,13 @@
 , enableShared ? !stdenv.hostPlatform.isStatic
 , enableStatic ? stdenv.hostPlatform.isStatic
 , webUISupport ? false
+
+# REMOVED
 , extraGrammars ? { }
 }:
 
+assert lib.assertMsg (extraGrammars == {}) "The `extraGrammars` for tree-sitter was removed, because the schema of extraGrammars was underspecified & undocumented. If you need support, please open an issue and ping @Profpatsch";
+
 let
   # to update: see ./README.md
   version = "0.20.7";
@@ -42,6 +46,8 @@ let
   fetchGrammar = (v: fetchgit { inherit (v) url rev sha256 fetchSubmodules; });
 
   # TODO: use linkFarm
+
+  # All grammar definitions’ source repositories.
   grammars =
     runCommand "grammars" { } ''
       mkdir $out
@@ -49,7 +55,7 @@ let
          (import ./grammars { inherit lib; })
          [
           (lib.mapAttrsToList
-            (name: grammar: "ln -s ${if grammar ? src then grammar.src else fetchGrammar grammar} $out/${name}\n"))
+            (name: grammar: "ln -s ${fetchGrammar grammar} $out/${name}\n"))
           lib.concatStrings
          ]}
     '';
@@ -60,10 +66,10 @@ let
         callPackage ./build-grammar.nix { } {
           language = name;
           inherit version;
-          source = if grammar ? src then grammar.src else fetchGrammar grammar;
+          source = fetchGrammar grammar;
           location = if grammar ? location then grammar.location else null;
         };
-      grammars' = import ./grammars { inherit lib; } // extraGrammars;
+      grammars' = import ./grammars { inherit lib; };
       grammars = grammars' //
         { tree-sitter-ocaml = grammars'.tree-sitter-ocaml // { location = "ocaml"; }; } //
         { tree-sitter-ocaml-interface = grammars'.tree-sitter-ocaml // { location = "interface"; }; } //
