From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/57] nixos/testing/matrix: Add module indirection to avoid ambiguous `name` module arg
Date: Mon, 04 Jul 2022 02:13:04 +0000
Message-ID: <180071.patch.5be6799343d4@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/5be6799343d4ba51b5570013d3f9a344d63c29d6
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix   | 57 ++++++++++++++++++++++------------
 nixos/lib/testing/params.nix   |  2 +-
 nixos/tests/avahi.nix          |  4 +--
 nixos/tests/cassandra.nix      |  8 ++---
 nixos/tests/hostname.nix       |  4 +--
 nixos/tests/networking.nix     | 42 ++++++++++++-------------
 nixos/tests/oci-containers.nix |  8 ++---
 7 files changed, 70 insertions(+), 55 deletions(-)

diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 0aa8c71a8143..2d8daba999cb 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -6,15 +6,7 @@ let
 
   extend = module: (extendModule module).config.result;
 
-  inMatrixModule = choiceName:
-    {
-      config = {
-        _matrixAttrsDone.${choiceName} = { };
-        _matrixRoot = false;
-      };
-    };
-
-  choice = choice@{ name, ... }: {
+  decisionModule = decision@{ name, ... }: {
     options = {
       after = mkOption {
         description = ''
@@ -62,15 +54,40 @@ let
         '';
       };
       value = mkOption {
-        type = types.lazyAttrsOf (extendModules { modules = [ (inMatrixModule choice.name) ]; attrArgName = choice.name; }).type;
+        type = types.lazyAttrsOf (types.submodule (choiceModule decision.name extendModules));
       };
     };
   };
+
+  choiceModule = decisionName: extendModules: { name, ... }: {
+    options = {
+      module = mkOption {
+        description = ''
+          The effects of making a choice. You can specify any test-level option here.
+
+          NixOS-level options can be specified in the {option}`nodes.<name>` and {option}`defaults` sub-options.
+        '';
+        example = { defaults.services.foo.backend = "xyz"; };
+        type = (extendModules { modules = [ (inMatrixModule decisionName name) ]; }).type;
+        default = { };
+      };
+    };
+  };
+
+  inMatrixModule = decisionName: choiceName:
+    {
+      config = {
+        _module.args.${decisionName} = choiceName;
+        matrixDecisionsMade.${decisionName} = choiceName;
+        matrixIsRoot = false;
+      };
+    };
+
 in
 {
   options = {
     matrix = mkOption {
-      type = types.lazyAttrsOf (types.submodule choice);
+      type = types.lazyAttrsOf (types.submodule decisionModule);
       description = ''
         Wake up, Neo...
 
@@ -79,7 +96,7 @@ in
         You define
 
         ```nix
-          matrix.pill.value.blue = { config, ... }: {
+          matrix.pill.value.blue.module = { config, ... }: {
             defaults.networking.domain = "bed.home.lan";
           };
         ```
@@ -89,7 +106,7 @@ in
         You define
 
         ```nix
-          matrix.pill.value.red = { config, ... }: {
+          matrix.pill.value.red.module = { config, ... }: {
             defaults.networking.domain = "wonderland.example.com";
           };
         ```
@@ -102,8 +119,8 @@ in
       '';
       default = { };
     };
-    _matrixAttrsDone = mkOption {
-      type = types.attrsOf (types.enum [{ }]);
+    matrixDecisionsMade = mkOption {
+      type = types.attrsOf types.str;
       default = { };
     };
     result = mkOption {
@@ -124,14 +141,14 @@ in
         We remove these when run on Hydra.
       '';
     };
-    _matrixRoot = mkOption {
+    matrixIsRoot = mkOption {
       default = true;
       internal = true;
     };
   };
   config = {
     _module.args =
-      if config._matrixRoot then
+      if config.matrixIsRoot then
         lib.mapAttrs
           (k: _: lib.mkOptionDefault (throw ''
             Test matrix module parameter `${k}` has not been decided yet.
@@ -145,7 +162,7 @@ in
             by adding the module parameter to the submodule definition itself.
             For example:
 
-                matrix.foo.value.bar = { config, lib, ${k}, ... }: {
+                matrix.foo.value.bar.module = { config, lib, ${k}, ... }: {
                   xyz = f ${k};
                 }
 
@@ -159,7 +176,7 @@ in
 
     result =
       let
-        choicesRemaining = lib.filterAttrs (choice: v: ! config._matrixAttrsDone?${choice}) config.matrix;
+        choicesRemaining = lib.filterAttrs (choice: v: ! config.matrixDecisionsMade?${choice}) config.matrix;
         isBefore = a: b:
           if lib.elem a.name b.value.after
           then true
@@ -201,7 +218,7 @@ in
       else
         lib.recurseIntoAttrs (
           optionalAttrs (!config.minimalResult) { inherit extend; }
-          // lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.result) config.matrix.${nextChoice}.value
+          // lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.module.result) config.matrix.${nextChoice}.value
         );
   };
 }
diff --git a/nixos/lib/testing/params.nix b/nixos/lib/testing/params.nix
index 8d4c4fa34168..896c747b0da7 100644
--- a/nixos/lib/testing/params.nix
+++ b/nixos/lib/testing/params.nix
@@ -7,7 +7,7 @@ in
     params = mkOption {
       description = ''
         A namespace for ad-hoc definitions that you can override in options
-        such as `interactive` and `matrix.<choice>.values.<name>`.
+        such as `interactive` and `matrix.<choice>.values.<name>.module`.
 
         These definitions are available in the `params` module argument.
       '';
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 6caea3b3323d..5de173fa05d6 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -6,8 +6,8 @@
     maintainers = [ eelco ];
   };
 
-  matrix.variation.value.plain = { };
-  matrix.variation.value.networkd = {
+  matrix.variation.value.plain.module = { };
+  matrix.variation.value.networkd.module = {
     defaults.networking = {
       useNetworkd = true;
       useDHCP = false;
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index 94cfa508c0a0..461463e7d551 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -49,10 +49,10 @@ in
   };
 
   matrix.version.value = {
-    cassandra_2_1 = { params.testPackage = pkgs.cassandra_2_1; };
-    cassandra_2_2 = { params.testPackage = pkgs.cassandra_2_2; };
-    cassandra_3_0 = { params.testPackage = pkgs.cassandra_3_0; };
-    cassandra_3_11 = { params.testPackage = pkgs.cassandra_3_11; };
+    cassandra_2_1.module = { params.testPackage = pkgs.cassandra_2_1; };
+    cassandra_2_2.module = { params.testPackage = pkgs.cassandra_2_2; };
+    cassandra_3_0.module = { params.testPackage = pkgs.cassandra_3_0; };
+    cassandra_3_11.module = { params.testPackage = pkgs.cassandra_3_11; };
   };
 
   defaults = {
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 8c2ae9ae64cd..3727c01e6f44 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -18,8 +18,8 @@ in
 
   name = "hostname-${fqdn}";
 
-  matrix.domain.value.explicit.params.domain = "adomain";
-  matrix.domain.value.implicit.params.domain = null;
+  matrix.domain.value.explicit.module.params.domain = "adomain";
+  matrix.domain.value.implicit.module.params.domain = null;
 
   nodes.machine = { lib, pkgs, ... }: {
     networking.hostName = hostName;
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 025dc8c66793..76920fbc598f 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -71,14 +71,14 @@ in {
   defaults.networking.useNetworkd = lib.mkForce networkd;
   name = "networking-${testcase}-${implementation}";
 
-  matrix.implementation.value.networkd = { ... }: {
+  matrix.implementation.value.networkd.module = { ... }: {
     _module.args.networkd = true;
   };
-  matrix.implementation.value.scripted = { ... }: {
+  matrix.implementation.value.scripted.module = { ... }: {
     _module.args.networkd = false;
   };
   matrix.testcase.value = {
-    loopback = {
+    loopback.module = {
       nodes.client = { pkgs, ... }: {
         networking.useDHCP = false;
       };
@@ -90,7 +90,7 @@ in {
         assert "inet6 ::1/128" in loopback_addresses
       '';
     };
-    static = {
+    static.module = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
@@ -143,7 +143,7 @@ in {
               client.wait_until_succeeds("ping -c 1 fd00:1234:5678:3::1")
         '';
     };
-    routeType = {
+    routeType.module = {
       nodes.client = { pkgs, ... }: {
         networking = {
           useDHCP = false;
@@ -160,7 +160,7 @@ in {
         client.succeed("ip -4 route list table local | grep 'local 192.168.1.127'")
       '';
     };
-    dhcpDefault = {
+    dhcpDefault.module = {
       nodes.router = router;
       nodes.client = { lib, ... }: {
         # Disable test driver default config
@@ -178,7 +178,7 @@ in {
         client.succeed("ping -c 1 192.168.1.2")
       '';
     };
-    dhcpSimple = {
+    dhcpSimple.module = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
@@ -232,7 +232,7 @@ in {
               router.wait_until_succeeds("ping -c 1 fd00:1234:5678:2::2")
         '';
     };
-    dhcpOneIf = {
+    dhcpOneIf.module = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
@@ -275,7 +275,7 @@ in {
               router.fail("ping -c 1 192.168.2.2")
         '';
     };
-    bond = let
+    bond.module = let
       node = address: { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
         networking = {
@@ -313,7 +313,7 @@ in {
                   client.succeed('grep -q "Bonding Mode: IEEE 802.3ad Dynamic link aggregation" /proc/net/bonding/bond0')
         '';
     };
-    bridge = let
+    bridge.module = let
       node = { address, vlan }: { pkgs, ... }: {
         virtualisation.vlans = [ vlan ];
         networking = {
@@ -358,7 +358,7 @@ in {
               router.wait_until_succeeds("ping -c 1 192.168.1.3")
         '';
     };
-    macvlan = {
+    macvlan.module = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         environment.systemPackages = [ pkgs.iptables ]; # to debug firewall rules
@@ -412,7 +412,7 @@ in {
               router.wait_until_succeeds("ping -c 1 192.168.1.3")
         '';
     };
-    fou = {
+    fou.module = {
       nodes.machine = { ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -456,7 +456,7 @@ in {
           } in fous, "fou4 exists"
         '';
     };
-    sit = let
+    sit.module = let
       node = { address4, remote, address6 }: { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -517,7 +517,7 @@ in {
               client2.wait_until_succeeds("ping -c 1 fc00::2")
         '';
     };
-    gre = let
+    gre.module = let
       node = { pkgs, ... }: {
         networking = {
           useDHCP = false;
@@ -627,7 +627,7 @@ in {
               assert links[0]['linkinfo']['info_data']['ttl'] == 255, "ttl not set for gre6Tunnel"
         '';
     };
-    vlan = let
+    vlan.module = let
       node = address: { pkgs, ... }: {
         #virtualisation.vlans = [ 1 ];
         networking = {
@@ -658,7 +658,7 @@ in {
               client2.succeed("ip addr show dev vlan >&2")
         '';
     };
-    virtual = {
+    virtual.module = {
       nodes.machine = {
         networking.useDHCP = false;
         networking.interfaces.tap0 = {
@@ -716,7 +716,7 @@ in {
             ), "Some virtual interface has not been properly cleaned:\n{}".format(residue)
       '';
     };
-    privacy = {
+    privacy.module = {
       nodes.router = { ... }: {
         virtualisation.vlans = [ 1 ];
         boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
@@ -796,7 +796,7 @@ in {
               )
         '';
     };
-    routes = {
+    routes.module = {
       nodes.machine = {
         networking.useDHCP = false;
         networking.interfaces.eth0 = {
@@ -875,7 +875,7 @@ in {
             ), "The IPv6 routing table has not been properly cleaned:\n{}".format(ipv6Residue)
       '';
     };
-    rename = {
+    rename.module = {
       nodes.machine = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -899,7 +899,7 @@ in {
     };
     # even with disabled networkd, systemd.network.links should work
     # (as it's handled by udev, not networkd)
-    link = {
+    link.module = {
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -920,7 +920,7 @@ in {
         assert "mtu 1442" in client.succeed("ip l show dev foo")
       '';
     };
-    wlanInterface = let
+    wlanInterface.module = let
       testMac = "06:00:00:00:02:00";
     in {
       nodes.machine = { pkgs, ... }: {
diff --git a/nixos/tests/oci-containers.nix b/nixos/tests/oci-containers.nix
index 81c9ef8312ba..0a2594e3f181 100644
--- a/nixos/tests/oci-containers.nix
+++ b/nixos/tests/oci-containers.nix
@@ -1,6 +1,4 @@
-{ config, lib, params, ... }:
-let inherit (params) backend;
-in
+{ config, lib, backend, ... }:
 {
   name = "oci-containers-${backend}";
 
@@ -8,8 +6,8 @@ in
     maintainers = with lib.maintainers; [ adisbladis benley ] ++ lib.teams.serokell.members;
   };
 
-  matrix.backend.value.docker.params.backend = "docker";
-  matrix.backend.value.podman.params.backend = "podman";
+  matrix.backend.value.docker.module = {};
+  matrix.backend.value.podman.module = {};
 
   nodes = {
     ${backend} = { pkgs, ... }: {
