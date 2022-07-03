From: "drorspei" <dror@pagaya.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixpkgs: added useRandomLayers option to pkgs.dockerTools.buildLayeredImage
Date: Sun, 03 Jul 2022 15:03:00 +0000
Message-ID: <180017.patch.db07b4ff0420@nixpkgs.nixlore.dev>
In-Reply-To: <180017@nixpkgs.nixlore.dev>
References: <180017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180017/commits/db07b4ff04202b98cf42b9bd5b68d351827a3be6
X-GitHub-Login: drorspei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if set then the packages are distributed randomly in the layers instead of a single package in every layer except the last one. This lets the layers be of more uniform size, making pulls from registeries faster.
---
 .../from_md/release-notes/rl-2211.section.xml | 10 ++++++
 .../manual/release-notes/rl-2211.section.md   |  2 ++
 pkgs/build-support/docker/default.nix         | 35 +++++++++++++------
 3 files changed, 37 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 4072a6f88c9c..53e0a9ffff0b 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -157,6 +157,16 @@
         </para>
       </listitem>
     </itemizedlist>
+    <itemizedlist spacing="compact">
+      <listitem>
+        <para>
+          <literal>pkgs.dockerTools.buildLayeredImage</literal> has a
+          new option <literal>useRandomLayers</literal> that if set then
+          packages are distributed randomly in the image layers, so that
+          layer sizes are more uniform.
+        </para>
+      </listitem>
+    </itemizedlist>
   </section>
   <section xml:id="sec-release-22.11-incompatibilities">
     <title>Backward Incompatibilities</title>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 3cc06bfd3dce..cb3fe18566c6 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -66,6 +66,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `pkgs.dockerTools.buildLayeredImage` has a new option `useRandomLayers` that if set then packages are distributed randomly in the image layers, so that layer sizes are more uniform.
+
 ## Backward Incompatibilities {#sec-release-22.11-incompatibilities}
 
 - The `isCompatible` predicate checking CPU compatibility is no longer exposed
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 75e0d52d921b..f90d6554107a 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -815,6 +815,9 @@ rec {
     , # We pick 100 to ensure there is plenty of room for extension. I
       # believe the actual maximum is 128.
       maxLayers ? 100
+    , # Whether or not to place the packages in random layers for more uniform
+      # layer size.
+      useRandomLayers ? false
     , # Whether to include store paths in the image. You generally want to leave
       # this on, but tooling may disable this to insert the store paths more
       # efficiently via other means, such as bind mounting the host store.
@@ -890,7 +893,7 @@ rec {
 
         conf = runCommand "${baseName}-conf.json"
           {
-            inherit fromImage maxLayers created;
+            inherit fromImage maxLayers created useRandomLayers;
             imageName = lib.toLower name;
             passthru.imageTag =
               if tag != null
@@ -951,15 +954,27 @@ rec {
           # following lines, double-check that your code behaves properly
           # when the number of layers equals:
           #      maxLayers-1, maxLayers, and maxLayers+1, 0
-          store_layers="$(
-            paths |
-              jq -sR '
-                rtrimstr("\n") | split("\n")
-                  | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
-                  | map(select(length > 0))
-              ' \
-                --argjson maxLayers "$availableLayers"
-          )"
+          if [ "$useRandomLayers" = '1' ]; then
+            store_layers="$(
+              paths | sort -R --random-source=/dev/zero |
+                jq -sR '
+                  rtrimstr("\n") | split("\n")
+                    | [([range(0;length)] | map((. % $maxLayers))), .] | transpose | group_by(.[0]) | map(. | map(.[1]))
+                    | map(select(length > 0))
+                ' \
+                  --argjson maxLayers "$availableLayers"
+            )"
+          else
+            store_layers="$(
+              paths |
+                jq -sR '
+                  rtrimstr("\n") | split("\n")
+                    | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
+                    | map(select(length > 0))
+                ' \
+                  --argjson maxLayers "$availableLayers"
+            )"
+          fi
 
           cat ${baseJson} | jq '
             . + {
