From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/system-path: correctly deal with packages with multiple outputs that have different priorities
Date: Thu, 14 Sep 2023 10:01:43 +0000
Message-ID: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086/commits/4c10a51fd2bd259be42928a18016b71ddc2dd028
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 105 ++++++++++++++++++++++++---
 nixos/tests/system-packages.nix      |   2 +-
 2 files changed, 94 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 8a073f7b8d50..69624b558fa4 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -18,7 +18,13 @@ let
       inherit (lib) types;
 
       outputsFor' = drv: lib.listToAttrs (
-        map (output: lib.nameValuePair output true) (lib.outputsFor drv)
+        map
+          (output: lib.nameValuePair output ({
+            enable = true;
+          } // lib.optionalAttrs (output ? meta.priority) {
+            inherit (meta.output) priority;
+          }))
+          (lib.outputsFor drv)
       );
 
       drvToAttrs = drv: {
@@ -60,14 +66,49 @@ let
               type = types.packageByOutPath;
               description = "The derivation that will be used for this package.";
             };
-            outputs = lib.mkOption {
-              type = types.attrsOf types.bool;
-              description = "The outputs to install for this package.";
-              default = outputsFor' config.package;
-              defaultText = ''
-                If no outputs are explicitly specified, we add the default outputs of the package.
-              '';
-            };
+            outputs =
+              let
+                # config gets shadowed below, so we assign it another name here
+                # to be able to access it still.
+                outerConfig = config;
+              in
+              lib.mkOption {
+                type = types.attrsOf (types.submodule ( { name, config, lib, ... }: {
+                  options = {
+                    enable = lib.mkEnableOption "the output" // {
+                      default = true;
+                    };
+                    name = lib.mkOption {
+                      type = types.str;
+                      default = name;
+                      description = "The name of this output.";
+                    };
+                    priority = lib.mkOption {
+                      type = types.nullOr (types.int // {
+                        # If an output gets selected twice with different priorities,
+                        # we want to retain the lower priority since nix-env
+                        # considers lower numerical values to indicate higher priority.
+                        # See https://nixos.org/manual/nix/stable/command-ref/nix-env/install.html
+                        merge = loc: defs:
+                          if defs == [] then abort "This case should never happen."
+                          else if length defs == 1 then (head defs).value
+                          else
+                            lib.foldl' (sum: el: lib.min sum el.value) (head defs).value (tail defs);
+                      });
+                      default = outerConfig.package.${name}.meta.priority or null;
+                      defaultText = ''
+                        The meta.priority value of the package, or null if there is no priority assigned.
+                      '';
+                      description = "The nix-env priority for this output.";
+                    };
+                  };
+                }));
+                default = outputsFor' config.package;
+                defaultText = ''
+                  The default outputs for the package, as defined by lib.outputsFor.
+                '';
+                description = "The outputs to install for this package.";
+              };
           };
         }))
       ));
@@ -79,11 +120,51 @@ let
       enabled = lib.filterAttrs (_: p: p.enable) ps;
       setOutputs = p:
         let
-          outputsToInstall = lib.mapAttrsToList lib.const (lib.filterAttrs (_: lib.id) p.outputs);
+          # Sentinel value in case the priority is null, used as an attrset key
+          none = "none";
+
+          priorityToString = prio: if prio == null then none else toString prio;
+
+          # Construct an attrset mapping priorities to the outputs of the current
+          # package that need to be installed with that priority.
+          # So the result is something like:
+          # {
+          #   "5" = [ "out" "man" ];
+          #   "8" = [ "lib" ];
+          # }
+          outputsToInstall =
+            let
+              addOutput = acc: output: {
+                ${priorityToString output.priority} =
+                  (acc.${priorityToString output.priority} or [ ]) ++ [
+                    output.name
+                  ];
+              };
+              in lib.foldlAttrs (acc: _: output: addOutput acc output) { } (
+                lib.filterAttrs (_: output: output.enable) p.outputs
+              );
+
+          # Set the priority of the drv to the given priority.
+          # If the given priority is the string "none", then we do nothing.
+          maybeSetPriority = maybePrio: drv:
+            if maybePrio == none
+            then drv
+            else lib.setPrioRecursively (lib.toInt maybePrio) drv;
         in
-        lib.setOutputsToInstall p.package outputsToInstall;
+        # Go over the attrset mapping priorities to outputs.
+        # We create an entry in the list for every priority, setting the priority
+        # of the derivation to the given value, and setting the outputsToInstall
+        # to the outputs for that priority.
+        lib.mapAttrsToList
+          (priority: outputs:
+            maybeSetPriority
+              priority
+              (lib.setOutputsToInstall p.package outputs)
+          )
+          outputsToInstall;
     in
-    lib.mapAttrsToList (_: setOutputs) enabled;
+    # For every enabled package, call setOutputs, and concat everything together.
+    lib.concatLists (lib.mapAttrsToList (_: setOutputs) enabled);
 
   requiredPackages = mapAttrs (name: pkg: setPrioRecursively ((pkg.meta.priority or 5) + 3) pkg)
     {
diff --git a/nixos/tests/system-packages.nix b/nixos/tests/system-packages.nix
index ed6dca0a972d..27c619f08636 100644
--- a/nixos/tests/system-packages.nix
+++ b/nixos/tests/system-packages.nix
@@ -55,7 +55,7 @@
           "gzip".enable = false;
 
           # Disable a non-default output of a package that was included elsewhere.
-          "multi".outputs.extra = lib.mkForce false;
+          "multi".outputs.extra.enable = lib.mkForce false;
 
           # Include a package using the attrset syntax.
           "fd".package = pkgs.fd;
