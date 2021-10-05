From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/79] nixos/containers-next: config -> system-config
Date: Tue, 05 Oct 2021 19:47:07 +0000
Message-ID: <140669.patch.2c2b642cb33b@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/2c2b642cb33b67446ccd4174046470f46c853210
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../containers-next/container-profile.nix     | 46 ++++++++---------
 .../containers-next/default.nix               |  4 +-
 nixos/tests/container-migration.nix           |  2 +-
 nixos/tests/containers-config-activation.nix  |  5 +-
 nixos/tests/containers-next-imperative.nix    | 50 +++++++++----------
 nixos/tests/containers-next.nix               |  8 +--
 .../nixos-nspawn/eval-container.nix           |  6 +--
 7 files changed, 59 insertions(+), 62 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/container-profile.nix b/nixos/modules/virtualisation/containers-next/container-profile.nix
index 1e29ae1250ae..b986c4732dd0 100644
--- a/nixos/modules/virtualisation/containers-next/container-profile.nix
+++ b/nixos/modules/virtualisation/containers-next/container-profile.nix
@@ -1,31 +1,29 @@
 { pkgs, lib, ... }: with lib; {
-  config = {
-    boot.isContainer = true;
+  boot.isContainer = true;
 
-    # We need a static libsudoers if we bind-mount into a user-namespaced
-    # container since the bind-mounts are owned by `nouser:nogroup` then (including
-    # `/nix/store`) and this doesn't like sudo.
-    security.sudo.package = mkDefault pkgs.sudo-nspawn;
+  # We need a static libsudoers if we bind-mount into a user-namespaced
+  # container since the bind-mounts are owned by `nouser:nogroup` then (including
+  # `/nix/store`) and this doesn't like sudo.
+  security.sudo.package = mkDefault pkgs.sudo-nspawn;
 
-    # Containers are supposed to use systemd-networkd to have a proper
-    # networking stack even during boot-up.
-    networking = {
-      useHostResolvConf = false;
-      useDHCP = false;
-      useNetworkd = true;
+  # Containers are supposed to use systemd-networkd to have a proper
+  # networking stack even during boot-up.
+  networking = {
+    useHostResolvConf = false;
+    useDHCP = false;
+    useNetworkd = true;
+  };
+  systemd.network.networks."20-host0" = {
+    matchConfig = {
+      Virtualization = "container";
+      Name = "host0";
     };
-    systemd.network.networks."20-host0" = {
-      matchConfig = {
-        Virtualization = "container";
-        Name = "host0";
-      };
-      dhcpConfig.UseTimezone = "yes";
-      networkConfig = {
-        DHCP = "yes";
-        LLDP = "yes";
-        EmitLLDP = "customer-bridge";
-        LinkLocalAddressing = mkDefault "ipv6";
-      };
+    dhcpConfig.UseTimezone = "yes";
+    networkConfig = {
+      DHCP = "yes";
+      LLDP = "yes";
+      EmitLLDP = "customer-bridge";
+      LinkLocalAddressing = mkDefault "ipv6";
     };
   };
 }
diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index e2338615a545..1eb9e7a38e87 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -152,7 +152,7 @@ let
               );
             };
           })
-        ] ++ (config.config);
+        ] ++ (config.system-config);
         prefix = [ "nixos" "containers" "instances" name "config" ];
       };
       inherit config;
@@ -409,7 +409,7 @@ in {
             '';
           };
 
-          config = mkOption {
+          system-config = mkOption {
             description = ''
               NixOS configuration for the container. See <citerefentry>
               <refentrytitle>configuration.nix</refentrytitle><manvolnum>5</manvolnum>
diff --git a/nixos/tests/container-migration.nix b/nixos/tests/container-migration.nix
index 39e42300d638..4da4630bdeee 100644
--- a/nixos/tests/container-migration.nix
+++ b/nixos/tests/container-migration.nix
@@ -121,7 +121,7 @@ in {
       };
 
       nixos.containers.instances = {
-        test1.config = {
+        test1.system-config = {
           systemd.network = {
             networks."10-mv-eth1" = {
               matchConfig.Name = "mv-eth1";
diff --git a/nixos/tests/containers-config-activation.nix b/nixos/tests/containers-config-activation.nix
index 16dabca4e59d..497eeb2743dc 100644
--- a/nixos/tests/containers-config-activation.nix
+++ b/nixos/tests/containers-config-activation.nix
@@ -35,7 +35,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
   };
 
   testvm = { ... }: {
-    systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
     networking = {
       useDHCP = false;
       useNetworkd = true;
@@ -58,7 +57,7 @@ in {
       nixos.containers.instances = lib.mkMerge [
         (lib.filterAttrs (name: lib.const (name != "teststop")) instances)
         {
-          dynamic.config = {
+          dynamic.system-config = {
             services.nginx = {
               enable = true;
               virtualHosts."localhost" = {
@@ -71,7 +70,7 @@ in {
           };
         }
         {
-          dynamic2.config = {
+          dynamic2.system-config = {
             services.nginx.enable = true;
           };
         }
diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
index 08a3415a3385..88b3ceda2008 100644
--- a/nixos/tests/containers-next-imperative.nix
+++ b/nixos/tests/containers-next-imperative.nix
@@ -45,7 +45,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       imperativeanddeclarative = { pkgs, ... }: {
         imports = [ base ];
         nixos.containers.instances.bar = {
-          config.environment.systemPackages = [ pkgs.hello ];
+          system-config.environment.systemPackages = [ pkgs.hello ];
           zone = "foo";
         };
 
@@ -58,15 +58,15 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       };
     };
 
-  testScript = let empty = pkgs.writeText "foo.nix" "{ config.nixpkgs = \"${../..}\"; }"; in ''
+  testScript = let empty = pkgs.writeText "foo.nix" "{ nixpkgs = \"${../..}\"; }"; in ''
     start_all()
 
     def create_container(vm):
         print(vm.succeed(
           "nixos-nspawn create foo ${pkgs.writeText "foo.nix" ''
             {
-              config.nixpkgs = "${../..}";
-              config.config = { pkgs, ... }:
+              nixpkgs = "${../..}";
+              system-config = { pkgs, ... }:
                 { environment.systemPackages = [ pkgs.hello ]; };
             }
           ''}"
@@ -96,9 +96,9 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         out = onlyimperative.fail(
             "nixos-nspawn --show-trace create bar ${pkgs.writeText "bar.nix" ''
               {
-                config.sharedNix = false;
-                config.nixpkgs = "${../..}";
-                config.config = { pkgs, ... }: {};
+                sharedNix = false;
+                nixpkgs = "${../..}";
+                system-config = { pkgs, ... }: {};
               }
             ''} 2>&1"
         )
@@ -124,8 +124,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         out = onlyimperative.fail(
             "nixos-nspawn 2>&1 create bar23 ${pkgs.writeText "bar23.nix" ''
               {
-                config.activation.strategy = "dynamic";
-                config.nixpkgs = "${../..}";
+                activation.strategy = "dynamic";
+                nixpkgs = "${../..}";
               }
             ''}"
         )
@@ -135,8 +135,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         out = onlyimperative.succeed(
             "nixos-nspawn update 2>&1 foo --reload --config ${pkgs.writeText "foo2.nix" ''
               {
-                config.nixpkgs = "${../..}";
-                config.config = { pkgs, ... }: {};
+                nixpkgs = "${../..}";
+                system-config = { pkgs, ... }: {};
               }
             ''}"
         )
@@ -163,10 +163,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         out = onlyimperative.succeed(
             "nixos-nspawn create foonet ${pkgs.writeText "foo2.nix" ''
               {
-                config.nixpkgs = "${../..}";
-                config.config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
-                config.network = {};
-                config.forwardPorts = [ { hostPort = 8080; containerPort = 80; } ];
+                nixpkgs = "${../..}";
+                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                network = {};
+                forwardPorts = [ { hostPort = 8080; containerPort = 80; } ];
               }
             ''}"
         )
@@ -190,10 +190,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         imperativeanddeclarative.succeed(
             "nixos-nspawn create foozone ${pkgs.writeText "foo2.nix" ''
               {
-                config.nixpkgs = "${../..}";
-                config.config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
-                config.network = {};
-                config.zone = "foo";
+                nixpkgs = "${../..}";
+                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                network = {};
+                zone = "foo";
               }
             ''}"
         )
@@ -205,10 +205,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         imperativeanddeclarative.fail(
             "nixos-nspawn create foozone2 ${pkgs.writeText "foo2.nix" ''
               {
-                config.nixpkgs = "${../..}";
-                config.config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
-                config.network = {};
-                config.zone = "foo2";
+                nixpkgs = "${../..}";
+                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                network = {};
+                zone = "foo2";
               }
             ''}"
         )
@@ -222,8 +222,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         onlyimperative.succeed(
             "nixos-nspawn create foonet2 ${pkgs.writeText "foonet2.nix" ''
               {
-                config.nixpkgs = "${../..}";
-                config.network.v4.static = {
+                nixpkgs = "${../..}";
+                network.v4.static = {
                   containerPool = [ "10.42.42.2/24" ];
                   hostAddresses = [
                     "10.42.42.1/24"
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 246007ddb234..c37cacc87509 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -103,7 +103,7 @@ in {
       interfaces.eth0.useDHCP = true;
     };
     nixos.containers = {
-      instances.vlandemo.config = {
+      instances.vlandemo.system-config = {
         systemd.network = {
           networks."10-mv-eth1" = {
             matchConfig.Name = "mv-eth1";
@@ -117,7 +117,7 @@ in {
       };
       instances.ephvlan = {
         ephemeral = true;
-        config.systemd.network = {
+        system-config.systemd.network = {
           networks."10-mv-eth1" = {
             matchConfig.Name = "mv-eth1";
             address = [ "192.168.2.9/24" ];
@@ -179,7 +179,7 @@ in {
             path = "${pkgs.writeText "totallysecret" "abc"}";
           }
         ];
-        config = { pkgs, ... }: {
+        system-config = { pkgs, ... }: {
           environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
           networking.firewall.allowedTCPPorts = [ 80 ];
           systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
@@ -204,7 +204,7 @@ in {
         network.v6.addrPool = lib.mkForce [];
         network.v4.addrPool = lib.mkForce [];
         network.v4.static.containerPool = [ "10.100.200.10/24" ];
-        config = { pkgs, ... }: {
+        system-config = { pkgs, ... }: {
           environment.systemPackages = [ pkgs.hello pkgs.nmap pkgs.dnsutils ];
           systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
           systemd.network.networks."20-host0".networkConfig.DNS = "fd24::1";
diff --git a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
index f7a870b7fff4..db3aefdf867b 100644
--- a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
+++ b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
@@ -23,7 +23,7 @@ let
         ];
       }
       ({ config, ... }: {
-        instances.imperative.config.imports = [
+        instances.imperative.system-config.imports = [
           (import (nixpkgs + "/nixos/modules/virtualisation/containers-next/container-profile.nix"))
           {
             systemd.network = {
@@ -51,7 +51,7 @@ let
 
   nixpkgs' = dummy.config.instances.imperative.nixpkgs;
   container = import (nixpkgs' + "/nixos") {
-    configuration.imports = dummy.config.instances.imperative.config;
+    configuration.imports = dummy.config.instances.imperative.system-config;
   };
   pkgs = import nixpkgs' { };
 
@@ -74,6 +74,6 @@ in
     paths = [
       container.system
       (pkgs.writeTextDir "data"
-        (builtins.toJSON (builtins.removeAttrs (dummy.config.instances.imperative) [ "config" ])))
+        (builtins.toJSON (builtins.removeAttrs (dummy.config.instances.imperative) [ "system-config" ])))
     ];
   })
