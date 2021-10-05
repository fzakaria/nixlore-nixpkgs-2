From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/79] nixos/containers-next: remove `rendered` option
Date: Tue, 05 Oct 2021 19:47:26 +0000
Message-ID: <140669.patch.f4e5691c1f2c@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/f4e5691c1f2c459d4a32916a93bf4131d16b48fe
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a hack to be able to introspect the config of a container e.g.
to find prometheus exporters, similar to how `resources.machines` in
nixops used to work. However, this is kinda dirty and can be solved in a
cleaner manner, i.e. by mapping the `system-config` option of each
declarative container to the evaluated NixOS system.
---
 .../containers-next/default.nix               | 49 +++++++------------
 nixos/tests/containers-next/basic.nix         | 10 +++-
 2 files changed, 26 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 06963c628760..91deee7fac9a 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -137,25 +137,7 @@ let
         };
       };
 
-  mkImage = name: config:
-    { container = import "${toString config.nixpkgs}/nixos/lib/eval-config.nix" {
-        system = pkgs.stdenv.hostPlatform.system;
-        modules = [
-          ./container-profile.nix
-          ({ pkgs, ... }: {
-            networking.hostName = name;
-            systemd.network.networks."20-host0" = {
-              address = mkIf (cfg.${name}.network != null) (
-                cfg.${name}.network.v4.static.containerPool
-                ++ cfg.${name}.network.v6.static.containerPool
-              );
-            };
-          })
-        ] ++ (config.system-config);
-        prefix = [ "nixos" "containers" "instances" name "config" ];
-      };
-      inherit config;
-    };
+  mkImage = name: config: { container = config.system-config; inherit config; };
 
   mkContainer = cfg: let inherit (cfg) container config; in mkMerge [
     {
@@ -220,18 +202,9 @@ in {
       '';
     };
 
-    rendered = mkOption {
-      type = types.attrsOf (types.attrsOf types.unspecified);
-      readOnly = true;
-      description = lib.mdDoc ''
-        Fully rendered configuration of each container. Helpful to introspect the config
-        from outside.
-      '';
-    };
-
     instances = mkOption {
       default = {};
-      type = types.attrsOf (types.submodule {
+      type = types.attrsOf (types.submodule ({ config, name, ... }: {
         options = {
           sharedNix = mkOption {
             default = true;
@@ -354,9 +327,23 @@ in {
               name = "NixOS configuration";
               merge = const (map (x: rec { imports = [ x.value ]; key = _file; _file = x.file; }));
             };
+            apply = x: import "${config.nixpkgs}/nixos/lib/eval-config.nix" {
+              system = pkgs.stdenv.hostPlatform.system;
+              modules = [
+                ./container-profile.nix
+                ({ pkgs, ... }: {
+                  networking.hostName = name;
+                  systemd.network.networks."20-host0" = {
+                    address = mkIf (config.network != null)
+                      (with config.network; v4.static.containerPool ++ v6.static.containerPool);
+                  };
+                })
+              ] ++ x;
+              prefix = [ "nixos" "containers" "instances" name "system-config" ];
+            };
           };
         };
-      });
+      }));
 
       description = lib.mdDoc ''
         Attribute set to define {manpage}`systemd.nspawn(5)`-managed containers. With this attribute-set,
@@ -411,8 +398,6 @@ in {
       inherit (radvd) config enable;
     };
 
-    nixos.containers.rendered = mapAttrs (const (x: x.container)) images;
-
     systemd = {
       network.networks = mkMerge
         ((flip mapAttrsToList cfg (name: config: optionalAttrs (config.network != null && config.zone == null) {
diff --git a/nixos/tests/containers-next/basic.nix b/nixos/tests/containers-next/basic.nix
index 465287b59e00..0ed382541573 100644
--- a/nixos/tests/containers-next/basic.nix
+++ b/nixos/tests/containers-next/basic.nix
@@ -33,7 +33,7 @@ in {
   };
 
   # Demo server which hosts nspawn machines.
-  nodes.server = { pkgs, lib, ... }: {
+  nodes.server = { pkgs, lib, config, ... }: {
     virtualisation.vlans = [ 1 ];
 
     # Local authoritative DNS server. Used to confirm how DNS is handled by nspawn by default.
@@ -131,6 +131,9 @@ in {
       };
     };
 
+    environment.etc."container-exposed-nginx-hosts".text = with lib;
+      concatStringsSep " " (attrNames config.nixos.containers.instances.container0.system-config.config.services.nginx.virtualHosts);
+
     systemd.nspawn.container2.execConfig.ResolvConf = "bind-host";
 
     systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
@@ -294,6 +297,11 @@ in {
             "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'sudo -u root /run/current-system/sw/bin/ls'"
         )
 
+    with subtest("Declarative container config is introspectable"):
+        server.succeed(
+            "test localhost = $(cat /etc/container-exposed-nginx-hosts)"
+        )
+
     server.succeed("machinectl poweroff container0")
     server.succeed("machinectl poweroff container1")
     server.succeed("machinectl poweroff publicnet")
