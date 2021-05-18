From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fixup! symlinkJoin: Add support for multiple outputs
Date: Tue, 18 May 2021 15:46:30 +0000
Message-ID: <123535.patch.49f87c80f03f@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/49f87c80f03fa04c38d45180eb7b4ad5ebf862f1
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 42 ++++++++++++++-----------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 2b1313bee5e0..bc4efd8b3a03 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -350,26 +350,32 @@ rec {
         shopt -s inherit_errexit
 
         mkdir -p $out
-      '' + lib.concatMapStrings (path: ''
-        ${lndir}/bin/lndir -silent ${path} $out
-      '') paths + lib.concatMapStrings (output: ''
+      ''
+      + lib.flip lib.concatMapStrings paths (path: ''
+          ${lndir}/bin/lndir -silent ${path} $out
+        '')
+      + lib.flip lib.concatMapStrings secondaryOutputs (output: ''
           output_path=''${${output}}
           mkdir -p $output_path
-        '' + lib.concatMapStrings (path: lib.optionalString (path ? ${output}) ''
-            ${lndir}/bin/lndir -silent ${path.${output}} $output_path
-
-            # Replace previously propagated build outputs with our
-            # main output
-            if [ -e $output_path/nix-support/propagated-build-inputs ]; then
-              cat ${path.${output}}/nix-support/propagated-build-inputs <(echo) >> propagated-build-inputs
-              rm $output_path/nix-support/propagated-build-inputs
-              ${replace}/bin/replace-literal ${path} $out propagated-build-inputs
-            fi
-          '') paths + ''
-          if [ -e propagated-build-inputs ]; then
-            mv propagated-build-inputs $output_path/nix-support/propagated-build-inputs
-          fi
-        '') secondaryOutputs + ''
+        ''
+        + lib.flip lib.concatMapStrings paths (path:
+            lib.optionalString (path.outputUnspecified or false && path ? ${output}) ''
+              ${lndir}/bin/lndir -silent ${path.${output}} $output_path
+
+              # Replace previously propagated build outputs with our
+              # main output
+              if [ -e $output_path/nix-support/propagated-build-inputs ]; then
+                cat ${path.${output}}/nix-support/propagated-build-inputs <(echo) >> propagated-build-inputs
+                rm $output_path/nix-support/propagated-build-inputs
+                ${replace}/bin/replace-literal ${path} $out propagated-build-inputs
+              fi
+            '')
+            + ''
+              if [ -e propagated-build-inputs ]; then
+                mv propagated-build-inputs $output_path/nix-support/propagated-build-inputs
+              fi
+            '')
+      + ''
         )
         ${postBuild}
       '');
