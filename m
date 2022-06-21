From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages.autoAddOpenGLRunpathHook: patch all outputs
Date: Tue, 21 Jun 2022 12:51:22 +0000
Message-ID: <178439.patch.c0fc4b2abc63@nixpkgs.nixlore.dev>
In-Reply-To: <178439@nixpkgs.nixlore.dev>
References: <178439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178439/commits/c0fc4b2abc6322db67b4ad4aac1ddb8ddcccfc43
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cudatoolkit/auto-add-opengl-runpath-hook.sh | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
index 0b0da336514a..d750b601af2d 100644
--- a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
+++ b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
@@ -1,9 +1,20 @@
+#!/usr/bin/env bash
+
 # Run autoOpenGLRunpath on all files
 echo "Sourcing auto-add-opengl-runpath-hook"
 
-autoAddOpenGLRunpathPhase  () {
-    # TODO: support multiple outputs
-    for file in $(find ${out,lib,bin} -type f); do
+autoAddOpenGLRunpathPhase() {
+    # shellcheck disable=SC2154 # ignore undeclared "outputs"
+    # shellcheck disable=SC2068 # ignore "double quote array expansions" for ${outputs[@]}
+    # FIXME: SC2044 (warning): For loops over find output are fragile. Use find -exec or a while read loop
+    for file in $(
+        find $(
+            for output in ${outputs[@]} ; do
+                [ -e ${!output} ] || continue
+                echo ${!output}
+            done
+        ) -type f
+    ); do
         addOpenGLRunpath $file
     done
 }
