From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/79] nixos/containers-next: only enable DHCP for a container's host0 if needed
Date: Tue, 05 Oct 2021 19:47:42 +0000
Message-ID: <140669.patch.5d7d31edfbb6@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/5d7d31edfbb6bddebb5cbf65a7c46a4668195af9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the container's host0 interface may remain in the
`configuring`, rather than `configured` state.
---
 .../containers-next/container-profile.nix     |  2 +-
 .../containers-next/default.nix               | 24 ++++++++++++------
 .../containers-next/config-activation.nix     | 25 +++++++++++++++++--
 3 files changed, 41 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/container-profile.nix b/nixos/modules/virtualisation/containers-next/container-profile.nix
index b986c4732dd0..ad94c8fd6d3b 100644
--- a/nixos/modules/virtualisation/containers-next/container-profile.nix
+++ b/nixos/modules/virtualisation/containers-next/container-profile.nix
@@ -20,7 +20,7 @@
     };
     dhcpConfig.UseTimezone = "yes";
     networkConfig = {
-      DHCP = "yes";
+      DHCP = lib.mkDefault "yes";
       LLDP = "yes";
       EmitLLDP = "customer-bridge";
       LinkLocalAddressing = mkDefault "ipv6";
diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 148740aceb71..32fe38b263af 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -25,6 +25,8 @@ let
       };
     '';
 
+  zoneCfg = config.nixos.containers.zones;
+
   interfaces.containers = attrNames cfg;
   interfaces.zones = attrNames config.nixos.containers.zones;
   radvd = {
@@ -349,9 +351,17 @@ in {
                 ./container-profile.nix
                 ({ pkgs, ... }: {
                   networking.hostName = name;
-                  systemd.network.networks."20-host0" = {
-                    address = mkIf (config.network != null)
-                      (with config.network; v4.static.containerPool ++ v6.static.containerPool);
+                  systemd.network.networks."20-host0" = mkIf (config.network != null) {
+                    address = with config.network; v4.static.containerPool ++ v6.static.containerPool;
+                    networkConfig = mkIf (
+                      config.zone != null
+                        && zoneCfg.${config.zone}.v4.addrPool == []
+                        && zoneCfg.${config.zone}.v6.addrPool == []
+                      || config.network.v4.addrPool == []
+                        && config.network.v6.addrPool == []
+                    ) {
+                      DHCP = "no";
+                    };
                   };
                 })
               ] ++ x;
@@ -429,10 +439,10 @@ in {
                 config.network.v4.static.hostAddresses
               ++ optionals (config.network.v6.static.hostAddresses != null)
                 config.network.v6.static.hostAddresses;
-              networkConfig = mkNetworkCfg (config.network.v4.addrPool != []) {
-                v4Nat = config.network.v4.nat;
-                v6Nat = config.network.v6.nat;
-              };
+            networkConfig = mkNetworkCfg (config.network.v4.addrPool != []) {
+              v4Nat = config.network.v4.nat;
+              v6Nat = config.network.v6.nat;
+            };
           };
         }) { } cfg
         // foldlAttrs (acc: name: zone: acc // {
diff --git a/nixos/tests/containers-next/config-activation.nix b/nixos/tests/containers-next/config-activation.nix
index 780d734deadb..a549de81373f 100644
--- a/nixos/tests/containers-next/config-activation.nix
+++ b/nixos/tests/containers-next/config-activation.nix
@@ -45,6 +45,18 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: let
       hostAddresses = [ "10.231.141.1/24" ];
     };
   };
+
+  instances.static = {
+    activation.strategy = "dynamic";
+    zone = "foo";
+    network = {
+      v4 = {
+        static.containerPool = [ "10.231.142.2/24" ];
+        addrPool = lib.mkForce [];
+      };
+      v6.addrPool = lib.mkForce [];
+    };
+  };
 in {
   name = "container-tests";
   meta = with pkgs.lib.maintainers; {
@@ -59,7 +71,14 @@ in {
         interfaces.eth0.useDHCP = true;
       };
 
-      nixos.containers = lib.mkDefault { inherit instances; };
+      nixos.containers = {
+        instances = lib.mkDefault instances;
+        zones.foo = {
+          hostAddresses = [ "10.231.142.1/24" ];
+          v4.addrPool = [];
+          v6.addrPool = [];
+        };
+      };
 
       specialisation = rec {
         configchange.configuration = { lib, pkgs, ... }: {
@@ -119,11 +138,13 @@ in {
         for i in ['dynamic', 'teststop', 'restart', 'reload']:
             assert i in available, f"Expected machine {i} in `machinectl output!"
 
-        for j in range(136, 142):
+        for j in range(136, 143):
             machine.wait_until_succeeds(f"ping -c3 10.231.{str(j)}.2 >&2")
 
         machine.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
 
+        machine.succeed("systemd-run -M static --pty --quiet -- /bin/sh --login -c 'networkctl | grep host0 | grep configured'")
+
         for m in ['reload', 'restart']:
             machine.fail(
                 f"systemd-run -M {m} --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
