From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter/update: add swift grammar
Date: Fri, 13 Jan 2023 08:05:34 +0000
Message-ID: <201680.c1381451091@nixpkgs.nixlore.dev>
In-Reply-To: <201680@nixpkgs.nixlore.dev>
References: <201680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201680#issuecomment-1381451091
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
src/scanner.c:1:10: fatal error: tree_sitter/parser.h: No such file or directory
    1 | #include <tree_sitter/parser.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
note: keeping build directory '/tmp/nix-build-tree-sitter-swift-grammar-0.20.7.drv-2'
error: builder for '/nix/store/4dzkp9qkinhc519lyyyqdxdycbzyjpi1-tree-sitter-swift-grammar-0.20.7.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/ivv3z2syjlvbf30n7kky7vj2vmdjqgs8-tree-sitter-swift-3cd052d
       > source root is tree-sitter-swift-3cd052d
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > src/scanner.c:1:10: fatal error: tree_sitter/parser.h: No such file or directory
       >     1 | #include <tree_sitter/parser.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       For full logs, run 'nix log /nix/store/4dzkp9qkinhc519lyyyqdxdycbzyjpi1-tree-sitter-swift-grammar-0.20.7.drv'.
```
Add this:
```diff
diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 728100c540b..7a31566e193 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -59,6 +59,7 @@ let
           inherit version;
           source = if grammar ? src then grammar.src else fetchGrammar grammar;
           location = if grammar ? location then grammar.location else null;
+          generate = if grammar ? generate then grammar.generate else false;
         };
       grammars' = import ./grammars { inherit lib; } // extraGrammars;
       grammars = grammars' //
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json
index f06409621d8..7b8868997e7 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json
@@ -7,5 +7,6 @@
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
-  "leaveDotGit": false
+  "leaveDotGit": false,
+  "generate": true
 }
```
