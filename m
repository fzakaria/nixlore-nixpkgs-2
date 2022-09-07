From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] tree-sitter/update: Write files atomically
Date: Wed, 07 Sep 2022 01:21:32 +0000
Message-ID: <190083.patch.6e2b61e30375@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083/commits/6e2b61e3037552f56c1a00aabcf1e12d26ea5e2f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise you can’t interrupt the process without creating
broken/half-written files.
---
 .../tools/parsing/tree-sitter/update.nix      | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index fb21f16d0657..97e68b981414 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -430,8 +430,9 @@ let
     mkdir -p "$outputDir"
     ${foreachSh allGrammars
       ({name, orga, repo}: ''
-        ${fetchImpl} fetch-repo '${lib.generators.toJSON {} {inherit orga repo;}}' \
-          > $outputDir/${name}.json
+        ${atomically-write} \
+          $outputDir/${name}.json \
+          ${fetchImpl} fetch-repo '${lib.generators.toJSON {} {inherit orga repo;}}'
       '')}
     ( echo "{ lib }:"
       echo "{"
@@ -443,5 +444,30 @@ let
       > "$outputDir/default.nix"
   '';
 
+  # Atomically write a file (just `>` redirection in bash
+  # empties a file even if the command crashes).
+  #
+  # Maybe there is an existing tool for that?
+  # But it’s easy enough to implement.
+  #
+  # Example:
+  #   atomically-write
+  #     ./to
+  #     echo "foo"
+  #
+  # will atomically write the string "foo" into ./to
+  atomically-write = writeShellScript "atomically-write" ''
+    set -e
+    to=$1
+    shift
+    # assumes that the tempfile is on the same file system, (or in memory)
+    # for the `mv` at the end to be more-or-less atomic.
+    tmp=$(${coreutils}/bin/mktemp -d)
+    trap 'rm -r "$tmp"' EXIT
+    "$@" \
+      > "$tmp/out"
+    mv "$tmp/out" "$to"
+  '';
+
 in
 update-all-grammars
