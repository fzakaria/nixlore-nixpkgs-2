From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] tree-sitter/grammars: prepare adding more fields to known repos
Date: Mon, 07 Nov 2022 14:16:11 +0000
Message-ID: <200028.patch.56597c4c3627@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/56597c4c36278c6f7f57535d119c3fce82514cb2
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these repos define multiple grammars, so we need to be able to
specify them, in order to remove the hack in the default.nix
---
 .../tools/parsing/tree-sitter/grammars.toml   | 93 ++++++++++++-------
 .../tools/parsing/tree-sitter/update.nix      |  7 +-
 2 files changed, 66 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars.toml b/pkgs/development/tools/parsing/tree-sitter/grammars.toml
index 9f9ecd308e3f..488cf5b81035 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars.toml
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars.toml
@@ -1,38 +1,6 @@
 # Grammar list:
 # https://github.com/tree-sitter/tree-sitter/blob/master/docs/index.md
 
-# Grammars we want to fetch from the tree-sitter github orga
-knownTreeSitterOrgGrammarRepos = [
-  "tree-sitter-javascript",
-  "tree-sitter-c",
-  "tree-sitter-json",
-  "tree-sitter-cpp",
-  "tree-sitter-ruby",
-  "tree-sitter-go",
-  "tree-sitter-c-sharp",
-  "tree-sitter-python",
-  "tree-sitter-typescript",
-  "tree-sitter-rust",
-  "tree-sitter-bash",
-  "tree-sitter-php",
-  "tree-sitter-java",
-  "tree-sitter-scala",
-  "tree-sitter-ocaml",
-  "tree-sitter-julia",
-  "tree-sitter-agda",
-  "tree-sitter-fluent",
-  "tree-sitter-html",
-  "tree-sitter-haskell",
-  "tree-sitter-regex",
-  "tree-sitter-css",
-  "tree-sitter-verilog",
-  "tree-sitter-jsdoc",
-  "tree-sitter-ql",
-  "tree-sitter-ql-dbscheme",
-  "tree-sitter-embedded-template",
-  "tree-sitter-tsq",
-  "tree-sitter-toml",
-]
 # repos of the tree-sitter github orga we want to ignore (not grammars)
 ignoredTreeSitterOrgRepos = [
   "tree-sitter",
@@ -61,6 +29,67 @@ ignoredTreeSitterOrgRepos = [
   "tree-sitter-swift",
 ]
 
+# Grammars we want to fetch from the tree-sitter github orga
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-javascript"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-c"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-json"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-cpp"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-ruby"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-go"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-c-sharp"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-python"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-typescript"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-rust"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-bash"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-php"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-java"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-scala"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-ocaml"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-julia"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-agda"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-fluent"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-html"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-haskell"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-regex"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-css"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-verilog"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-jsdoc"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-ql"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-ql-dbscheme"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-embedded-template"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-tsq"
+[[knownTreeSitterOrgGrammarRepos]]
+repo = "tree-sitter-toml"
+
+
 # Additional grammars that are not in the official github orga.
 # If you need a grammar that already exists in the official orga,
 # make sure to give it a different name.
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 4f140c949733..0ccc9cf80beb 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -20,7 +20,7 @@ let
       # All grammars in the tree sitter orga we know of
       treeSitterOrgaGrammars =
         lib.listToAttrs (map
-          (repo:
+          ({repo, ...}:
             {
               name = repo;
               value = {
@@ -65,9 +65,12 @@ let
         printf = "${coreutils}/bin/printf";
       };
       inherit (grammarsToml)
-        knownTreeSitterOrgGrammarRepos
         ignoredTreeSitterOrgRepos
         ;
+      knownTreeSitterOrgGrammarRepos =
+        map
+          ({repo, ...}: repo)
+          grammarsToml.knownTreeSitterOrgGrammarRepos;
     }
     (writers.writePython3 "updateImpl" {
         flakeIgnore = ["E501"];
