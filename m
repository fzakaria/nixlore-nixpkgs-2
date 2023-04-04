From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] singularity-tools: replace mkLayer with writeMultipleReferenceseToFile
Date: Tue, 04 Apr 2023 11:15:12 +0000
Message-ID: <224636.patch.a20cda6f5cd4@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636/commits/a20cda6f5cd44d2b3bed00c66e9cf0aaa1454ba8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../singularity-tools/default.nix             | 25 ++-----------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index ee9268bc5b7a..88cefa15c54c 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , runCommand
 , vmTools
-, writeReferencesToFile
+, writeMultipleReferencesToFile
 , writeScript
 , e2fsprogs
 , gawk
@@ -20,22 +20,6 @@ rec {
       ${text}
     '';
 
-  mkLayer =
-    { name
-    , contents ? [ ]
-      # May be "apptainer" instead of "singularity"
-    , projectName ? (singularity.projectName or "singularity")
-    }:
-    runCommand "${projectName}-layer-${name}"
-      {
-        inherit contents;
-      } ''
-      mkdir $out
-      for f in $contents ; do
-        cp -ra $f $out/
-      done
-    '';
-
   buildImage =
     let
       defaultSingularity = singularity;
@@ -50,18 +34,13 @@ rec {
     }:
     let
       projectName = singularity.projectName or "singularity";
-      layer = mkLayer {
-        inherit name;
-        contents = contents ++ [ bash runScriptFile ];
-        inherit projectName;
-      };
       runAsRootFile = shellScript "run-as-root.sh" runAsRoot;
       runScriptFile = shellScript "run-script.sh" runScript;
       result = vmTools.runInLinuxVM (
         runCommand "${projectName}-image-${name}.img"
           {
             buildInputs = [ singularity e2fsprogs util-linux gawk ];
-            layerClosure = writeReferencesToFile layer;
+            layerClosure = writeMultipleReferencesToFile (contents ++ [ bash runScriptFile ]);
             preVM = vmTools.createEmptyImage {
               size = diskSize;
               fullName = "${projectName}-run-disk";
