From: "bhpdt" <no-reply@pdtpartners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.dockerTools.buildLayeredImage: support custom layer packing strategies
Date: Mon, 15 Mar 2021 17:42:58 +0000
Message-ID: <116446.patch.4772681c2a80@nixpkgs.nixlore.dev>
In-Reply-To: <116446@nixpkgs.nixlore.dev>
References: <116446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116446/commits/4772681c2a809bd695f9fc7ee48b864ae224e8b4
X-GitHub-Login: bhpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default algorithm does not work particularly well for some use cases, such
as applications with very large dependency closures when we want to optimize
iterative releases of the same application container rather than optimize across
different application containers.

Currently there's limited sharing, since almost all of the packages are in the
final layer along with the app itself. This commit adds a new layering strategy
which will emphasize cache hits for the application itself and the dependencies
closest to the application, which are the most likely to change, while leaving
the more-likely-to-be-constant low-level dependencies smooshed into the first layer.

Since the current algorithm likely works well for many use cases, this leaves
the default unchanged, but enhances `buildLayeredImage` to be able to take a
per-nix-expression custom layering algorithm as a parameter.
---
 doc/builders/images/dockertools.section.md    | 48 +++++++++++++++++--
 nixos/tests/docker-tools.nix                  | 25 ++++++++++
 pkgs/build-support/docker/default.nix         | 30 ++++--------
 pkgs/build-support/docker/examples.nix        | 29 +++++++++--
 .../docker/layer-strategies/default.nix       | 16 +++++++
 .../popularity_weighted_bottom.sh             | 12 +++++
 .../popularity_weighted_top.py                | 15 ++++++
 7 files changed, 148 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/build-support/docker/layer-strategies/default.nix
 create mode 100644 pkgs/build-support/docker/layer-strategies/popularity_weighted_bottom.sh
 create mode 100644 pkgs/build-support/docker/layer-strategies/popularity_weighted_top.py

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 40d4dba1b85e..c0da1e5161ed 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -137,6 +137,10 @@ Create a Docker image with many of the store paths being on their own layer to i
 
     *Maximum:* `125`
 
+`layerStrategy` _optional_
+
+: Script to determine how to pack the closure into layers.
+
 `extraCommands` _optional_
 
 : Shell commands to run while building the final layer, without access to most of the layer contents. Changes to this layer are "on top" of all the other layers, so can create additional directories and files.
@@ -177,16 +181,54 @@ pkgs.dockerTools.buildLayeredImage {
 
 ### Adjusting `maxLayers` {#dockerTools-buildLayeredImage-arg-maxLayers}
 
-Increasing the `maxLayers` increases the number of layers which have a chance to be shared between different images.
+Increasing the `maxLayers` increases the number of layers which have a chance to be shared between different images. The value provided is asserted to be >= 2, since nixpkgs uses one layer itself for config.
 
 Modern Docker installations support up to 128 layers, however older versions support as few as 42.
 
 If the produced image will not be extended by other Docker builds, it is safe to set `maxLayers` to `128`. However it will be impossible to extend the image further.
 
-The first (`maxLayers-2`) most "popular" paths will have their own individual layers, then layer \#`maxLayers-1` will contain all the remaining "unpopular" paths, and finally layer \#`maxLayers` will contain the Image configuration.
-
 Docker's Layers are not inherently ordered, they are content-addressable and are not explicitly layered until they are composed in to an Image.
 
+### Adjusting `layerStrategy` for layer bin packing {#dockerTools-buildLayeredImage-arg-layerStrategy}
+
+If the application has fewer than `maxLayers` packages in its dependency closure, then `buildLayeredImage` he can always provide an optimal set of layers by just put in one package of each layer. However, if the application has more dependences than available layers, it needs to use a strategy for determining which layers should have which packages.
+
+Since it is hard to provide one strategy that is globally optimal for all types of applications, `buildLayeredImage` exposes the ability to plug in a custom algorithm via `layerStrategy`. This must be a program which will:
+
+1. Read the provided `availableLayers` count from its first argument (this is `maxLayers` minus 1 for the image configuration layer).
+2. Get passed a popularity-weighted topological sort of the dependency graph on stdin.
+3. Produce on stdout a JSON list of lists, where the ith element is a list of the packages to go into the ith layer.
+
+Individual applications can implement their own layer packing strategies, but there are two that ship with nixpkgs itself. These can be passed like so:
+
+```nix
+pkgs.dockerTools.buildImage {
+  name = "hello";
+  ...
+  layerStrategy = pkgs.dockerTools.layeredStrategies.popularityWeightedBottom;
+}
+```
+
+#### `layeredStrategies.popularityWeightedBottom` {#ssec-pkgs-dockerTools-layeredStrategies-popularityWeightedBottom}
+
+This is the default layer strategy if left unspecified. This will populate the first `maxLayers-2` most "popular" paths in their own individual layers, then place all remaining paths together into layer `maxLayers-1`. Layer `maxLayers` will contain the image configuration.
+
+This has the effect of storing core infrastructure packages that are likely to be shared across different applications into base layers, and then putting all the application and all of its remaining dependencies into the last layer.
+
+#### `layeredStrategies.popularityWeightedTop` {#ssec-pkgs-dockerTools-layeredStrategies-popularityWeightedTop}
+
+This container layering strategy will:
+
+- Put the highest `$maxLayers-1` packages in the dependency graph into layers `[2, $maxLayers-1]`, one package per layer.
+- Put every other dependency (the remaining collection of low-level infra deps) into layer 1.
+- Put the image configuration into layer `$maxLayers`.
+
+This has the effect of always putting the final application and its closest dependencies in their own layers, which minimizes layer diffs for iterative uploads of that same application to the container registry and container runtime download.
+
+This strategy is unlikely to share layers across *different* applications, but instead optimizes for iterative version releases of the *same* application, when the application has many dependencies.
+
+In the event that the application has fewer than `$maxLayers` dependencies, this strategy is equivalent to the first one. It differs only in the heuristic for packing multiple packages into one layer.
+
 ## streamLayeredImage {#ssec-pkgs-dockerTools-streamLayeredImage}
 
 Builds a script which, when run, will stream an uncompressed tarball of a Docker image to stdout. The arguments to this function are as for `buildLayeredImage`. This method of constructing an image does not realize the image into the Nix store, so it saves on IO and disk/cache space, particularly with large images.
diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 1cc554d002b2..0411074edd0b 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -219,6 +219,31 @@ import ./make-test-python.nix ({ pkgs, ... }: {
             "docker run bulk-layer ls /bin/hello",
         )
 
+    with subtest(
+        "Ensure the bulk layer weighted algorithms each pack hello correctly according to their strategy"
+    ):
+        docker.succeed(
+            "docker load --input='${pkgs.dockerTools.examples.bulk-layer-bottom-weighted}'",
+            "docker run bulk-layer-bottom-weighted /bin/hello",
+        )
+
+        docker.succeed(
+            "docker load --input='${pkgs.dockerTools.examples.bulk-layer-top-weighted}'",
+            "docker run bulk-layer-top-weighted /bin/hello",
+        )
+
+        docker.succeed(
+            # The final application should have been compacted with other
+            # runtime dependencies into the final layer. E.g., the final layer
+            # does contain hello, but it is NOT a singleton.
+            "docker history bulk-layer-bottom-weighted --format '{{.Comment}}' | head -2 | tail -1 | grep -v \"\['${pkgs.hello}'\]\" | grep ${pkgs.hello}"
+        )
+
+        docker.succeed(
+            # The final application should have been installed by itself in the 2nd layer
+            "docker history bulk-layer-top-weighted  --format '{{.Comment}}' | head -2 | tail -1 | grep \"\['${pkgs.hello}'\]\""
+        )
+
     with subtest("Ensure correct behavior when no store is needed"):
         # This check tests that buildLayeredImage can build images that don't need a store.
         docker.succeed(
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index fec289f0ff1e..62a4a48bda4b 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -31,6 +31,7 @@
   writeText,
   writeTextDir,
   writePython3,
+  writeShellScript,
   system,  # Note: This is the cross system we're compiling for
 }:
 
@@ -724,6 +725,8 @@ rec {
     })
   );
 
+  layerStrategies = import ./layer-strategies/default.nix { inherit writePython3 writeShellScript; };
+
   streamLayeredImage = {
     # Image Name
     name,
@@ -740,7 +743,10 @@ rec {
     extraCommands ? "",
     # We pick 100 to ensure there is plenty of room for extension. I
     # believe the actual maximum is 128.
-    maxLayers ? 100
+    maxLayers ? 100,
+    # Arbitrary program which will determine how to pack the closure into
+    # layers. See dockertools manual for details.
+    layerStrategy ? layerStrategies.popularityWeightedBottom
   }:
     assert
       (lib.assertMsg (maxLayers > 1)
@@ -821,25 +827,9 @@ rec {
                          unnecessaryDrvs}
         }
 
-        # Create $maxLayers worth of Docker Layers, one layer per store path
-        # unless there are more paths than $maxLayers. In that case, create
-        # $maxLayers-1 for the most popular layers, and smush the remainaing
-        # store paths in to one final layer.
-        #
-        # The following code is fiddly w.r.t. ensuring every layer is
-        # created, and that no paths are missed. If you change the
-        # following lines, double-check that your code behaves properly
-        # when the number of layers equals:
-        #      maxLayers-1, maxLayers, and maxLayers+1, 0
-        store_layers="$(
-          paths |
-            jq -sR '
-              rtrimstr("\n") | split("\n")
-                | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
-                | map(select(length > 0))
-            ' \
-              --argjson maxLayers "$(( maxLayers - 1 ))" # one layer will be taken up by the customisation layer
-        )"
+        # One layer will be taken up by the customisation layer
+        availableLayers="$((maxLayers - 1))"
+        store_layers=$(paths | ${layerStrategy} "$availableLayers")
 
         cat ${baseJson} | jq '
           . + {
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 9e33a42af23e..6f3496fd1162 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -283,13 +283,34 @@ rec {
   bulk-layer = pkgs.dockerTools.buildLayeredImage {
     name = "bulk-layer";
     tag = "latest";
-    contents = with pkgs; [
-      coreutils hello
-    ];
+    contents = with pkgs; [ coreutils hello ];
     maxLayers = 2;
   };
 
-  # 18. Create a "layered" image without nix store layers. This is not
+  # 19. Create a layered image with more packages in its transitive closure than
+  # max layers, using the "bottom weighted" (default) layer packing strategy.
+  # This will put 'hello' with other runtime deps that do not fit into final
+  # layer, leaving lower layers for infra pkgs like glibc.
+  bulk-layer-bottom-weighted = pkgs.dockerTools.buildLayeredImage {
+    name = "bulk-layer-bottom-weighted";
+    tag = "latest";
+    contents = with pkgs; [ hello ];
+    layerStrategy = pkgs.dockerTools.layerStrategies.popularityWeightedBottom;
+    maxLayers = 3;
+  };
+
+  # 20. Create a layered image with more packages in its transitive closure than
+  # max layers, using the "top weighted" layer packing strategy. This will put
+  # 'hello' by itself as the final layer.
+  bulk-layer-top-weighted = pkgs.dockerTools.buildLayeredImage {
+    name = "bulk-layer-top-weighted";
+    tag = "latest";
+    contents = with pkgs; [ hello ];
+    layerStrategy = pkgs.dockerTools.layerStrategies.popularityWeightedTop;
+    maxLayers = 3;
+  };
+
+  # 21. Create a "layered" image without nix store layers. This is not
   # recommended, but can be useful for base images in rare cases.
   no-store-paths = pkgs.dockerTools.buildLayeredImage {
     name = "no-store-paths";
diff --git a/pkgs/build-support/docker/layer-strategies/default.nix b/pkgs/build-support/docker/layer-strategies/default.nix
new file mode 100644
index 000000000000..a45cfa16e0f3
--- /dev/null
+++ b/pkgs/build-support/docker/layer-strategies/default.nix
@@ -0,0 +1,16 @@
+{ writePython3, writeShellScript }:
+let
+
+  # See manual for documentation on these layer strategy algorithms:
+  # ../../../../doc/builders/images/dockertools.section.md
+
+  popularityWeightedBottom =
+    let text = builtins.readFile ./popularity_weighted_bottom.sh;
+    in writeShellScript "popularity-weighted-bottom" text;
+
+  popularityWeightedTop = writePython3 "popularity-weighted-top" {
+  } ./popularity_weighted_top.py;
+
+in {
+  inherit popularityWeightedBottom popularityWeightedTop;
+}
diff --git a/pkgs/build-support/docker/layer-strategies/popularity_weighted_bottom.sh b/pkgs/build-support/docker/layer-strategies/popularity_weighted_bottom.sh
new file mode 100644
index 000000000000..85669f126928
--- /dev/null
+++ b/pkgs/build-support/docker/layer-strategies/popularity_weighted_bottom.sh
@@ -0,0 +1,12 @@
+availableLayers=$1
+
+# The following code is fiddly w.r.t. ensuring every layer is created, and
+# that no paths are missed. If you change the following lines, double-check
+# that your code behaves properly when the number of layers equals:
+#      maxLayers-1, maxLayers, and maxLayers+1, 0
+jq -sR '
+    rtrimstr("\n") | split("\n")
+    | (.[:$availableLayers-1] | map([.])) + [ .[$availableLayers-1:] ]
+    | map(select(length > 0))
+' \
+    --argjson availableLayers "$availableLayers"
diff --git a/pkgs/build-support/docker/layer-strategies/popularity_weighted_top.py b/pkgs/build-support/docker/layer-strategies/popularity_weighted_top.py
new file mode 100644
index 000000000000..0c938d4394d2
--- /dev/null
+++ b/pkgs/build-support/docker/layer-strategies/popularity_weighted_top.py
@@ -0,0 +1,15 @@
+import json
+import sys
+
+available_layers = int(sys.argv[1])
+pkgs = [x.strip() for x in sys.stdin.readlines()]
+
+# Layers [2, limit] have 1 pkg each, of the user's top-most pkgs,
+# and layer 1 has the remainder.
+user_pkgs = pkgs[-(available_layers - 1):]
+layers = [pkgs[:-(available_layers - 1)]]
+
+for pkg in user_pkgs:
+    layers.append([pkg])
+
+print(json.dumps(layers))
