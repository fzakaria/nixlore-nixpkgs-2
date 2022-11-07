From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] tree-sitter: remove `language` name changes
Date: Mon, 07 Nov 2022 14:16:10 +0000
Message-ID: <200028.patch.cf355011cfa2@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/cf355011cfa2e645872462878ee62a242c5901f3
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `language` attr is only used for the grammar name, changing it
makes no sense at all, and makes the output names irregular.

I read something about nvim inferring the language from the filepath
or something, I seriously hope that’s not A Thing, and if it is, we
should find a different way of solving that.

The tree-sitter integration is not specific to nvim, so it shouldn’t
have nvim hacks.
---
 .../development/tools/parsing/tree-sitter/build-grammar.nix | 6 +++++-
 pkgs/development/tools/parsing/tree-sitter/default.nix      | 6 +++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix b/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
index a4d8d7324f99..47bbf5e9a735 100644
--- a/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
@@ -12,6 +12,7 @@
 , version
   # source for the language grammar
 , source
+  # subdirectory inside of source that contains the actual grammar, or `null` of none.
 , location ? null
 }:
 
@@ -20,7 +21,10 @@ stdenv.mkDerivation rec {
   pname = "${language}-grammar";
   inherit version;
 
-  src = if location == null then source else "${source}/${location}";
+  src =
+    if location == null
+    then source
+    else "${source}/${location}";
 
   buildInputs = [ tree-sitter ];
 
diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 3c59e03db9e9..af7ea347bdc6 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -47,11 +47,12 @@ let
     '' + (lib.concatStrings (lib.mapAttrsToList
       (name: grammar: "ln -s ${if grammar ? src then grammar.src else fetchGrammar grammar} $out/${name}\n")
       (import ./grammars { inherit lib; }))));
+
   builtGrammars =
     let
       change = name: grammar:
         callPackage ./build-grammar.nix { } {
-          language = if grammar ? language then grammar.language else name;
+          language = name;
           inherit version;
           source = if grammar ? src then grammar.src else fetchGrammar grammar;
           location = if grammar ? location then grammar.location else null;
@@ -60,11 +61,10 @@ let
       grammars = grammars' //
         { tree-sitter-ocaml = grammars'.tree-sitter-ocaml // { location = "ocaml"; }; } //
         { tree-sitter-ocaml-interface = grammars'.tree-sitter-ocaml // { location = "interface"; }; } //
-        { tree-sitter-org-nvim = grammars'.tree-sitter-org-nvim // { language = "org"; }; } //
         { tree-sitter-typescript = grammars'.tree-sitter-typescript // { location = "typescript"; }; } //
         { tree-sitter-tsx = grammars'.tree-sitter-typescript // { location = "tsx"; }; } //
         { tree-sitter-markdown = grammars'.tree-sitter-markdown // { location = "tree-sitter-markdown"; }; } //
-        { tree-sitter-markdown-inline = grammars'.tree-sitter-markdown // { language = "markdown_inline"; location = "tree-sitter-markdown-inline"; }; };
+        { tree-sitter-markdown-inline = grammars'.tree-sitter-markdown // { location = "tree-sitter-markdown-inline"; }; };
     in
     lib.mapAttrs change (grammars);
 
