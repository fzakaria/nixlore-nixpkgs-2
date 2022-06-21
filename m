From: "Josh Bennett" <31481092+joshuajbennett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockerTools: Improve caching for multiLayered docker builds
Date: Tue, 21 Jun 2022 21:42:48 +0000
Message-ID: <178497.patch.e030d680b3bb@nixpkgs.nixlore.dev>
In-Reply-To: <178497@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497/commits/e030d680b3bba3a1b51c3466d846ea1629e5ff8f
X-GitHub-Login: joshuajbennett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are often more than 125 layers when using the dockerTools.buildLayeredImage
function to push applications with many dependencies. These additional layers end
up getting smushed into the final layer with the application binary,
resulting in potentially large layer uploads whenever new application
versions are pushed. This change prioritizes the final layer so that the
top level closure resides on its own, greatly improving layer caching
(1.5 GB -> 70 MB in one application).
---
 pkgs/build-support/docker/default.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 75e0d52d921b..56057cb6435f 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -952,15 +952,24 @@ rec {
           # when the number of layers equals:
           #      maxLayers-1, maxLayers, and maxLayers+1, 0
           store_layers="$(
-            paths |
-              jq -sR '
-                rtrimstr("\n") | split("\n")
-                  | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
+            if [[ $availableLayers -eq 1 ]]; then
+              paths |
+                jq -sR '
+                  rtrimstr("\n") | split("\n")
+                  | (.[:0] | map([.])) + [ .[0:] ]
                   | map(select(length > 0))
-              ' \
-                --argjson maxLayers "$availableLayers"
+                '
+            else
+              paths |
+                jq -sR --argjson maxLayers $availableLayers '
+                  rtrimstr("\n") | split("\n")
+                  | (.[:$maxLayers-2] | map([.])) + [ .[$maxLayers-2:-1] ] + [ [.[-1]] ]
+                  | map(select(length > 0))
+                '
+            fi
           )"
 
+
           cat ${baseJson} | jq '
             . + {
               "store_dir": $store_dir,
