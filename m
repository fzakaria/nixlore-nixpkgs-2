From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] tree-sitter/update: move list construction to allGrammars & docs
Date: Mon, 07 Nov 2022 14:16:06 +0000
Message-ID: <200028.patch.93473a51b014@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/93473a51b014b9adbecd133438c3f658763671ba
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The allGrammars had to be patched at both use-sites, so let’s pull
that into the original definition.

Adds a few more docstrings.
---
 .../tools/parsing/tree-sitter/update.nix      | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index ff4f7feeb2da..a01ad36b34ae 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -16,6 +16,7 @@ let
 
   allGrammars =
     let
+      # All grammars in the tree sitter orga we know of
       treeSitterOrgaGrammars =
         lib.listToAttrs (map
           (repo:
@@ -28,8 +29,18 @@ let
             })
           grammarsToml.knownTreeSitterOrgGrammarRepos);
 
+      merged =
+        mergeAttrsUnique
+          grammarsToml.otherGrammars
+          treeSitterOrgaGrammars;
     in
-    mergeAttrsUnique grammarsToml.otherGrammars treeSitterOrgaGrammars;
+      # a list of {nixRepoAttrName, orga, repo}
+      lib.mapAttrsToList
+        (nixRepoAttrName: attrs: attrs // {
+          inherit nixRepoAttrName;
+        })
+        merged;
+
 
   # TODO: move to lib
   mergeAttrsUnique = left: right:
@@ -45,8 +56,6 @@ let
 
 
 
-  jsonFile = name: val: (formats.json { }).generate name val;
-
   # implementation of the updater
   updateImpl = passArgs "updateImpl-with-args" {
       binaries = {
@@ -70,7 +79,11 @@ let
       ${script} "$@"
   '';
 
+  # a list of nix values as a newline-separated json string,
+  # one entry per line
   jsonNewlines = lib.concatMapStringsSep "\n" (lib.generators.toJSON {});
+  # a pretty-printed value as json file
+  jsonFile = name: val: (formats.json { }).generate name val;
 
   # Run the given script for each of the attr list.
   # The attrs are passed to the script as a json value.
@@ -83,9 +96,14 @@ let
   # This will depend on your local environment, but that is intentional.
   outputDir = "${toString ./.}/grammars";
 
+  # final script
   update-all-grammars = writeShellScript "update-all-grammars.sh" ''
     set -euo pipefail
-   ${updateImpl} fetch-and-check-tree-sitter-repos '{}'
+
+    # first make sure we know about all upsteam repos
+    ${updateImpl} fetch-and-check-tree-sitter-repos '{}'
+
+    # Then write one json file for each prefetched repo, in parallel
     echo "writing files to ${outputDir}" 1>&2
     mkdir -p "${outputDir}"
     ${forEachParallel
@@ -93,23 +111,17 @@ let
         (writeShellScript "fetch-repo" ''
             ${updateImpl} fetch-repo "$1"
         '')
-        (lib.mapAttrsToList
-          (nixRepoAttrName: attrs: attrs // {
-            inherit
-              nixRepoAttrName
-              outputDir;
-          })
+        (map
+          (grammar: grammar // { inherit outputDir; })
           allGrammars)
     }
+
+    # finally, write a default.nix that calls all grammars
     ${updateImpl} print-all-grammars-nix-file "$(< ${
         jsonFile "all-grammars.json" {
-          allGrammars =
-            (lib.mapAttrsToList
-              (nixRepoAttrName: attrs: attrs // {
-                inherit nixRepoAttrName;
-              })
-              allGrammars);
-          inherit outputDir;
+          inherit
+            allGrammars
+            outputDir;
         }
     })"
   '';
