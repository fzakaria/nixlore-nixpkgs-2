From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] build-support/docker: use runCommand in make-layers.nix
Date: Tue, 11 May 2021 17:15:10 +0000
Message-ID: <122608.patch.266283bec3ae@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608/commits/266283bec3ae3ba1616da7b705c4c133f2ad51a6
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/make-layers.nix | 31 +++++++++++++----------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/docker/make-layers.nix b/pkgs/build-support/docker/make-layers.nix
index dbb54d738744..0c13673ee7b0 100644
--- a/pkgs/build-support/docker/make-layers.nix
+++ b/pkgs/build-support/docker/make-layers.nix
@@ -3,7 +3,7 @@
   flattenReferencesGraph,
   lib,
   jq,
-  stdenvNoCC,
+  runCommand,
 }:
 {
   closureRoots,
@@ -16,17 +16,21 @@
 if closureRoots == [ ] then
   builtins.toFile "docker-layers-empty" "[]"
 else
-  stdenvNoCC.mkDerivation {
-    name = "docker-layers";
-    __structuredAttrs = true;
-    # graph, exclude_paths and pipeline are expected by the
-    # flatten_references_graph executable.
-    exportReferencesGraph.graph = closureRoots;
-    exclude_paths = excludePaths;
-    inherit pipeline;
-    # builder cannot refer to derivation outputs
-    PATH = "${coreutils}/bin:${flattenReferencesGraph}/bin:${jq}/bin";
-    builder = builtins.toFile "docker-make-layers-builder" ''
+  runCommand "docker-layers"
+    {
+      __structuredAttrs = true;
+      # graph, exclude_paths and pipeline are expected by the
+      # flatten_references_graph executable.
+      exportReferencesGraph.graph = closureRoots;
+      exclude_paths = excludePaths;
+      inherit pipeline;
+      nativeBuildInputs = [
+        coreutils
+        flattenReferencesGraph
+        jq
+      ];
+    }
+    ''
       . .attrs.sh
 
       flatten_references_graph_arg=.attrs.json
@@ -43,5 +47,4 @@ else
 
       ${lib.optionalString debug "export DEBUG=True"}
       flatten_references_graph "$flatten_references_graph_arg" > ''${outputs[out]}
-    '';
-  }
+    ''
