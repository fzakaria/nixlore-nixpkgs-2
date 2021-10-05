From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/79] nixos/containers-next: minor refactorings / cleanups
Date: Tue, 05 Oct 2021 19:47:35 +0000
Message-ID: <140669.patch.8cc3b5216ee2@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/8cc3b5216ee208bd5daf65733c6413a5d0eac915
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Simplify a bunch of expressions
* Don't check for an empty string in `radvd.config` to set `enable` to
  `true`, check for the structured data instead.
* Also prohibit containers with `strategy = "dynamic";` to disable
  shared-nix. It has the same problem as strategy=reload.
---
 .../containers-next/default.nix               | 57 +++++++++----------
 nixos/tests/containers-next/basic.nix         |  1 +
 2 files changed, 27 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index f302834a60ae..dcd13f44065e 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -25,20 +25,21 @@ let
       };
     '';
 
-  radvd.enable = "" != stringAsChars (x: if x == " " || x == "\n" then "" else x) radvd.config;
-
-  radvd.config = ''
-    ${concatMapStrings
-      (x: mkRadvdSection "veth" x cfg.${x}.network.v6.addrPool)
-      (filter
-        (n: cfg.${n}.network != null && cfg.${n}.zone == null)
-        (attrNames cfg))
-    }
-    ${concatMapStrings
-      (x: mkRadvdSection "zone" x config.nixos.containers.zones.${x}.v6.addrPool)
-      (attrNames config.nixos.containers.zones)
-    }
-  '';
+  interfaces.containers = attrNames cfg;
+  interfaces.zones = attrNames config.nixos.containers.zones;
+  radvd = {
+    enable = with interfaces; containers != [] || zones != [];
+    config = concatStringsSep "\n" [
+      (concatMapStrings
+        (x: mkRadvdSection "veth" x cfg.${x}.network.v6.addrPool)
+        (filter
+          (n: cfg.${n}.network != null && cfg.${n}.zone == null)
+          (attrNames cfg)))
+      (concatMapStrings
+        (x: mkRadvdSection "zone" x config.nixos.containers.zones.${x}.v6.addrPool)
+        (attrNames config.nixos.containers.zones))
+    ];
+  };
 
   mkMatchCfg = type: name:
     assert elem type [ "veth" "zone" ]; {
@@ -56,9 +57,6 @@ let
     IPv6AcceptRA = "no";
   };
 
-  recUpdate3 = a: b: c:
-    recursiveUpdate a (recursiveUpdate b c);
-
   mkStaticNetOpts = v:
     assert elem v [ 4 6 ]; {
       "v${toString v}".static = {
@@ -304,10 +302,11 @@ in {
 
           network = mkOption {
             type = types.nullOr (types.submodule {
-              options = recUpdate3
+              options = foldl recursiveUpdate {} [
                 (mkNetworkingOpts "veth")
                 (mkStaticNetOpts 4)
-                (mkStaticNetOpts 6);
+                (mkStaticNetOpts 6)
+              ];
             });
             default = null;
             description = lib.mdDoc ''
@@ -372,8 +371,8 @@ in {
       { assertion = config.networking.useNetworkd;
         message = "Only networkd is supported!";
       }
-    ] ++ (flip concatMap (attrNames config.nixos.containers.instances) (n: let inst = cfg.${n}; in [
-      { assertion = inst.zone != null -> (config.nixos.containers.zones != null && config.nixos.containers.zones ? ${inst.zone});
+    ] ++ (foldlAttrs (acc: n: inst: acc ++ [
+      { assertion = inst.zone != null -> (config.nixos.containers.zones != null && config.nixos.containers.zones?${inst.zone});
         message = ''
           No configuration found for zone `${inst.zone}'!
           (Invalid container: ${n})
@@ -385,18 +384,16 @@ in {
           container `${n}' already uses zone `${inst.zone}'!
         '';
       }
-      { assertion = !inst.sharedNix -> inst.activation.strategy != "reload";
+      { assertion = !inst.sharedNix -> ! (elem inst.activation.strategy [ "reload" "dynamic" ]);
         message = ''
           Cannot reload a container with `sharedNix' disabled! As soon as the
           `BindReadOnly='-options change, a config activation can't be done without a reboot
           (affected: ${n})!
         '';
       }
-    ]));
+    ]) [ ] cfg);
 
-    services.radvd = {
-      inherit (radvd) config enable;
-    };
+    services = { inherit radvd; };
 
     systemd = {
       network.networks = mkMerge
@@ -428,10 +425,8 @@ in {
 
       nspawn = mapAttrs (const mkContainer) images;
       targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);
-      services = listToAttrs (flip map (attrNames cfg) (container:
-        let
-          inherit (cfg.${container}) activation credentials;
-        in nameValuePair "systemd-nspawn@${container}" {
+      services = flip mapAttrs' cfg (container: { activation, credentials, ... }:
+        nameValuePair "systemd-nspawn@${container}" {
           preStart = mkBefore ''
             if [ ! -d /var/lib/machines/${container} ]; then
               mkdir -p /var/lib/machines/${container}/{etc,var,nix/var/nix}
@@ -482,7 +477,7 @@ in {
             })
           ];
         }
-      ));
+      );
     };
   };
 }
diff --git a/nixos/tests/containers-next/basic.nix b/nixos/tests/containers-next/basic.nix
index 7da6429be029..47c0d5440d59 100644
--- a/nixos/tests/containers-next/basic.nix
+++ b/nixos/tests/containers-next/basic.nix
@@ -107,6 +107,7 @@ in {
       };
       container1 = {
         sharedNix = false;
+        activation.strategy = "restart";
         nixpkgs = ../../..;
         zone = "foo";
         network.v6.addrPool = lib.mkForce [];
