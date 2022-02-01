From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow grouping derivations into explicit layers
Date: Tue, 01 Feb 2022 10:51:15 +0000
Message-ID: <157670.patch.45ce774c3c93@nixpkgs.nixlore.dev>
In-Reply-To: <157670@nixpkgs.nixlore.dev>
References: <157670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157670/commits/45ce774c3c93b73b382f3711cf219e1764b21892
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 1b6c340f7f0c..2c5dd30e3d07 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -806,6 +806,8 @@ rec {
       fromImage ? null
     , # Files to put on the image (a nix store path or list of paths).
       contents ? [ ]
+    , # List of lists of paths to explicitly put into individual layers
+      explicitLayers ? [ ]
     , # Docker config; e.g. what command to run on the container.
       config ? { }
     , # Time of creation of the image. Passing "now" will make the
@@ -923,7 +925,7 @@ rec {
           paths() {
             cat $paths ${lib.concatMapStringsSep " "
                            (path: "| (grep -v ${path} || true)")
-                           unnecessaryDrvs}
+                           (unnecessaryDrvs ++ (lib.concatLists explicitLayers))}
           }
 
           # Compute the number of layers that are already used by a potential
@@ -939,10 +941,14 @@ rec {
           # one layer will be taken up by the customisation layer
           (( usedLayers += 1 ))
 
+          # explicitLayers
+          (( usedLayers += ${toString (lib.length explicitLayers)} ))
+
           if ! (( $usedLayers < $maxLayers )); then
-            echo >&2 "Error: usedLayers $usedLayers layers to store 'fromImage' and" \
-                      "'extraCommands', but only maxLayers=$maxLayers were" \
-                      "allowed. At least 1 layer is required to store contents."
+            echo >&2 "Error: usedLayers $usedLayers layers to store 'fromImage'," \
+                      "`explicitLayers`, and 'extraCommands', but only" \
+                      "maxLayers=$maxLayers were allowed." \
+                      "At least 1 layer is required to store contents."
             exit 1
           fi
           availableLayers=$(( maxLayers - usedLayers ))
@@ -961,10 +967,11 @@ rec {
             paths |
               jq -sR '
                 rtrimstr("\n") | split("\n")
-                  | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
+                  | (.[:$maxLayers-1] | map([.])) + $explicitLayers + [ .[$maxLayers-1:] ]
                   | map(select(length > 0))
               ' \
-                --argjson maxLayers "$availableLayers"
+                --argjson maxLayers "$availableLayers" \
+                --argjson explicitLayers '${builtins.toJSON explicitLayers}'
           )"
 
           cat ${baseJson} | jq '
