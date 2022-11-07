From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] tree-sitter: reformulate `grammars` with lib.pipe
Date: Mon, 07 Nov 2022 14:16:13 +0000
Message-ID: <200028.patch.1bd586a26b4e@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/1bd586a26b4e49f20eac9ec05cc3e30e882968e3
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is just an elaborate linkFarm command.
---
 .../tools/parsing/tree-sitter/default.nix          | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index af7ea347bdc6..5334e8726895 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -41,12 +41,18 @@ let
 
   fetchGrammar = (v: fetchgit { inherit (v) url rev sha256 fetchSubmodules; });
 
+  # TODO: use linkFarm
   grammars =
-    runCommand "grammars" { } (''
+    runCommand "grammars" { } ''
       mkdir $out
-    '' + (lib.concatStrings (lib.mapAttrsToList
-      (name: grammar: "ln -s ${if grammar ? src then grammar.src else fetchGrammar grammar} $out/${name}\n")
-      (import ./grammars { inherit lib; }))));
+      ${lib.pipe
+         (import ./grammars { inherit lib; })
+         [
+          (lib.mapAttrsToList
+            (name: grammar: "ln -s ${if grammar ? src then grammar.src else fetchGrammar grammar} $out/${name}\n"))
+          lib.concatStrings
+         ]}
+    '';
 
   builtGrammars =
     let
