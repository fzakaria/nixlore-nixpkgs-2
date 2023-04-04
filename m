From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] trivial-builders: add writeMultipleReferencesToFile
Date: Tue, 04 Apr 2023 11:15:09 +0000
Message-ID: <224636.patch.341c5213ed4c@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636/commits/341c5213ed4c7b12880c24861a0a96354d34eed8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builder takes a list `path` and reduces the
`writeMultipleReferencesToFile` result of each element to a file.
It would be helpful when building a container image from a list of
packages.
---
 pkgs/build-support/trivial-builders.nix | 30 +++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index e4c2ffb70349..f50b76d2e1a9 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -761,6 +761,36 @@ rec {
         writeDirectReferencesToFile (writeText "string-file" string);
 
 
+  /**
+   * Write the references (i.e. the runtime dependencies in the Nix store) of the elements in `paths' to a file.
+   * The elements are sorted according to their hashes, and duplicated lines are removed.
+   */
+  writeMultipleReferencesToFile = paths: runCommand "runtime-deps-multiple" {
+    # Uniquely sort the input paths to reduce unnessesary rebuilds
+    referencesFiles = map writeReferencesToFile (lib.pipe (map toString paths) [ (builtins.sort builtins.lessThan) lib.unique ]);
+  } ''
+    touch "$out"
+    declare -A referencesDict=()
+    for refFile in $referencesFiles; do
+      while read ref; do
+        if [[ "''${ref:0:${toString (lib.stringLength builtins.storeDir + 1)}}" == "${builtins.storeDir}/" ]]; then
+          refHash="''${ref:${toString (lib.stringLength builtins.storeDir + 1)}:32}"
+          refTail="$(stripHash "$ref")"
+          # Set if not set before
+          : "''${referencesDict["$refHash"]="$refTail"}"
+        fi
+      done < "$refFile"
+    done
+    if (( "''${#referencesDict[@]}" )); then
+      declare -a hashesSorted
+      IFS=$'\n' hashesSorted=( $(sort <<<"''${!referencesDict[*]}") )
+      for refHash in ''${hashesSorted[@]}; do
+        echo "${builtins.storeDir}/$refHash-''${referencesDict[$refHash]}" >> "$out"
+      done
+    fi
+  '';
+
+
   /* Print an error message if the file with the specified name and
     hash doesn't exist in the Nix store. This function should only
     be used by non-redistributable software with an unfree license
