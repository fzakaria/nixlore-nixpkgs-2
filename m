From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/57] nixos/testing/network.nix: Fix for specialisations and specialArgs.name
Date: Mon, 04 Jul 2022 02:12:53 +0000
Message-ID: <180071.patch.182a72900f64@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/182a72900f6425397d4e43a5c5d84870d720e5a3
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this, it relied on being able to `imports` from the `name`
module argument, which wasn't really necessary and required a
potentially quite breaking change. We can revert that now.
---
 nixos/lib/testing/network.nix | 149 +++++++++++++++++++++-------------
 1 file changed, 93 insertions(+), 56 deletions(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index dfdd9b8314a2..c87abee30c93 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -1,75 +1,112 @@
 { lib, nodes, ... }:
 
-with lib;
+let
+  inherit (lib)
+    attrNames concatMap concatMapStrings flip forEach head
+    listToAttrs mkDefault mkOption nameValuePair optionalString
+    range types zipListsWith zipLists
+    ;
 
+  nodeNumbers =
+    listToAttrs
+      (zipListsWith
+        nameValuePair
+        (attrNames nodes)
+        (range 1 254)
+      );
 
-let
-  machines = attrNames nodes;
+  networkModule = { config, nodes, pkgs, ... }:
+    let
+      interfacesNumbered = zipLists config.virtualisation.vlans (range 1 255);
+      interfaces = forEach interfacesNumbered ({ fst, snd }:
+        nameValuePair "eth${toString snd}" {
+          ipv4.addresses =
+            [{
+              address = "192.168.${toString fst}.${toString config.virtualisation.test.nodeNumber}";
+              prefixLength = 24;
+            }];
+        });
 
-  machinesNumbered = zipLists machines (range 1 254);
+      networkConfig =
+        {
+          networking.hostName = mkDefault config.virtualisation.test.nodeName;
 
-  nodes_ = forEach machinesNumbered (m: nameValuePair m.fst
-    [
-      ({ config, nodes, pkgs, ... }:
-        let
-          interfacesNumbered = zipLists config.virtualisation.vlans (range 1 255);
-          interfaces = forEach interfacesNumbered ({ fst, snd }:
-            nameValuePair "eth${toString snd}" {
-              ipv4.addresses =
-                [{
-                  address = "192.168.${toString fst}.${toString m.snd}";
-                  prefixLength = 24;
-                }];
-            });
+          networking.interfaces = listToAttrs interfaces;
 
-          networkConfig =
-            {
-              networking.hostName = mkDefault m.fst;
+          networking.primaryIPAddress =
+            optionalString (interfaces != [ ]) (head (head interfaces).value.ipv4.addresses).address;
 
-              networking.interfaces = listToAttrs interfaces;
+          # Put the IP addresses of all VMs in this machine's
+          # /etc/hosts file.  If a machine has multiple
+          # interfaces, use the IP address corresponding to
+          # the first interface (i.e. the first network in its
+          # virtualisation.vlans option).
+          networking.extraHosts = flip concatMapStrings (attrNames nodes)
+            (m':
+              let config = nodes.${m'}; in
+              optionalString (config.networking.primaryIPAddress != "")
+                ("${config.networking.primaryIPAddress} " +
+                  optionalString (config.networking.domain != null)
+                    "${config.networking.hostName}.${config.networking.domain} " +
+                  "${config.networking.hostName}\n"));
 
-              networking.primaryIPAddress =
-                optionalString (interfaces != [ ]) (head (head interfaces).value.ipv4.addresses).address;
+          virtualisation.qemu.options =
+            let qemu-common = import ../qemu-common.nix { inherit lib pkgs; };
+            in
+            flip concatMap interfacesNumbered
+              ({ fst, snd }: qemu-common.qemuNICFlags snd fst config.virtualisation.test.nodeNumber);
+        };
 
-              # Put the IP addresses of all VMs in this machine's
-              # /etc/hosts file.  If a machine has multiple
-              # interfaces, use the IP address corresponding to
-              # the first interface (i.e. the first network in its
-              # virtualisation.vlans option).
-              networking.extraHosts = flip concatMapStrings machines
-                (m':
-                  let config = getAttr m' nodes; in
-                  optionalString (config.networking.primaryIPAddress != "")
-                    ("${config.networking.primaryIPAddress} " +
-                      optionalString (config.networking.domain != null)
-                        "${config.networking.hostName}.${config.networking.domain} " +
-                      "${config.networking.hostName}\n"));
+    in
+    {
+      key = "ip-address";
+      config = networkConfig // {
+        # Expose the networkConfig items for tests like nixops
+        # that need to recreate the network config.
+        system.build.networkConfig = networkConfig;
+      };
+    };
 
-              virtualisation.qemu.options =
-                let qemu-common = import ../qemu-common.nix { inherit lib pkgs; };
-                in
-                flip concatMap interfacesNumbered
-                  ({ fst, snd }: qemu-common.qemuNICFlags snd fst m.snd);
-            };
+  nodeNumberModule = (regular@{ config, name, ... }: {
+    options = {
+      virtualisation.test.nodeName = mkOption {
+        internal = true;
+        default = name;
+        # We need to force this in specilisations, otherwise it'd be
+        # readOnly = true;
+        description = ''
+          The `name` in `nodes.<name>`; stable across `specialisations`.
+        '';
+      };
+      virtualisation.test.nodeNumber = mkOption {
+        internal = true;
+        type = types.int;
+        readOnly = true;
+        default = nodeNumbers.${config.virtualisation.test.nodeName};
+        description = ''
+          A unique number assigned for each node in `nodes`.
+        '';
+      };
 
-        in
-        {
-          key = "ip-address";
-          config = networkConfig // {
-            # Expose the networkConfig items for tests like nixops
-            # that need to recreate the network config.
-            system.build.networkConfig = networkConfig;
+      # specialisations override the `name` module argument,
+      # so we push the real `virtualisation.test.nodeName`.
+      specialisation = mkOption {
+        type = types.attrsOf (types.submodule {
+          options.configuration = mkOption {
+            type = types.submodule ({
+              config.virtualisation.test.nodeName =
+                # assert regular.config.virtualisation.test.nodeName != "configuration";
+                regular.config.virtualisation.test.nodeName;
+            });
           };
-        }
-      )
-    ]);
+        });
+      };
+    };
+  });
 
-  extraNodeConfigs = lib.listToAttrs nodes_;
 in
 {
   config = {
-    defaults = { config, name, ... }: {
-      imports = extraNodeConfigs.${name};
-    };
+    defaults = { imports = [ networkModule nodeNumberModule ]; };
   };
 }
