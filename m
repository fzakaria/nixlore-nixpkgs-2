From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] nixos/testing: Rename <choice>.module -> <choice>.extraConfig
Date: Mon, 06 Jun 2022 14:17:25 +0000
Message-ID: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/ecd4e7316c54212c3c43939e46e9717f07eae650
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../writing-nixos-tests.section.md            | 46 +++++++++----------
 nixos/lib/testing/matrix.nix                  | 22 ++++-----
 nixos/tests/avahi.nix                         |  4 +-
 nixos/tests/cassandra.nix                     |  8 ++--
 nixos/tests/networking.nix                    | 44 +++++++++---------
 5 files changed, 62 insertions(+), 62 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 6a0deff1e9e8..423c288d84fc 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -478,7 +478,7 @@ non-trivial because of the requirements imposed by `nix-build`, hydra and
 take care of this for you.
 
 These options work by duplicating the entire test module configuration below
-the `matrix.<decision>.choice.<choice>.module` options.
+the `matrix.<decision>.choice.<choice>.extraConfig` options.
 Laziness makes this pattern efficient.
 
 The test framework ([`runTest`](#sec-calling-nixos-tests)) takes care of
@@ -491,8 +491,8 @@ A parameterized test may look as follows:
 { lib, backend, ... }: {
   name = "foo-${backend}";
 
-  matrix.backend.choice.smtp.module = {};
-  matrix.backend.choice.rest.module = {};
+  matrix.backend.choice.smtp.extraConfig = {};
+  matrix.backend.choice.rest.extraConfig = {};
 
   defaults.services.foo.backend = backend;
 
@@ -523,28 +523,28 @@ It has picked up on the `matrix` and only returns the derivations constructed fo
 
 The arguments to the test module, which is called by `runTest` to create each configuration in the matrix, are built up as follows:
  - `<decision>` in `matrix.<decision>` corresponds to the argument name to the test module.
- - `<choice>` in `choice.<choice>` corresponds to the named argument's value as a string by default. A different value can be set with [`choice.<choice>.value`](#opt-matrix._name_.choice._name_.value) or by adding configuration via [`choice.<choice>.module`](#opt-matrix._name_.choice._name_.module).
+ - `<choice>` in `choice.<choice>` corresponds to the named argument's value as a string by default. A different value can be set with [`choice.<choice>.value`](#test-opt-matrix._name_.choice._name_.value) or by adding configuration via [`choice.<choice>.extraConfig`](#test-opt-matrix._name_.choice._name_.extraConfig).
 
 `runTest` works by invoking the module system to lazily produce all option values, and then extracts only specific values from it.
 This means that some options exist, but are never evaluated.
-For example, when `matrix` is set, `nodes.<name>` is ignored in favor of `matrix.<decision>.choice.<choice>.module.nodes.<name>`.
+For example, when `matrix` is set, `nodes.<name>` is ignored in favor of `matrix.<decision>.choice.<choice>.extraConfig.nodes.<name>`.
 
-Nonetheless, the definitions in `nodes.<name>` are useful, as they also contribute to `matrix.<decision>.choice.<choice>.module.nodes.<name>`.
-The `module` option always duplicates and extends the root of the test configuration.
+Nonetheless, the definitions in `nodes.<name>` are useful, as they also contribute to `matrix.<decision>.choice.<choice>.extraConfig.nodes.<name>`.
+The `extraConfig` option always duplicates and extends the root of the test configuration.
 
 Some variations aren't simply parametric, but require specific configuration for some choices.
-These can be added in the `module` submodule.
+These can be added in the `extraConfig` submodule.
 
 The following example shows how tests in a test matrix can be quite different, while sharing common configuration.
 
 ```nix
 { lib, setup, ... }: {
-  matrix.backend.choice.smtp.module = { lib, ... }: {
+  matrix.backend.choice.smtp.extraConfig = { lib, ... }: {
     defaults.services.foo.backend = "smtp";
     nodes.smtpserver = { … };
     _module.args.setup = "";
   };
-  matrix.backend.choice.rest.module = { lib, ... }: {
+  matrix.backend.choice.rest.extraConfig = { lib, ... }: {
     _module.args.setup = ''
       # extra setup for the rest backend
       # …
@@ -565,18 +565,18 @@ The example shows the solutions to the following problems:
  - One test case needs extra setup to be done in the `testScript`. It uses an ad hoc module argument called `setup` to achieve this.
 
 You may notice that the test appears to pull a `setup` value out of thin air.
-Indeed this would fail if `runTest` had accessed `testScript` directly instead of looking inside the `matrix.<...>.module` options.
-In those `matrix.<...>.module` contexts, the definition of `testScript` is valid.
+Indeed this would fail if `runTest` had accessed `testScript` directly instead of looking inside the `matrix.<...>.extraConfig` options.
+In those `matrix.<...>.extraConfig` contexts, the definition of `testScript` is valid.
 Thanks to laziness, the invalid `testScript` is never accessed and never becomes a problem.
 
-You may also notice that there was no use of the `backend` module argument anymore, as all decisions' effects were defined in the `matrix.<...>.module` options. You could re-add the `backend` to the parameter list to combine both styles.
+You may also notice that there was no use of the `backend` module argument anymore, as all decisions' effects were defined in the `matrix.<...>.extraConfig` options. You could re-add the `backend` to the parameter list to combine both styles.
 
 If you have many test cases, but few non-empty `setup` values, you could define a default value for the module argument instead:
 
 ```nix
 { lib, setup, ... }: {
   _module.args.setup = lib.mkDefault "";
-  matrix.backend.choice.smtp.module = { lib, ... }: {
+  matrix.backend.choice.smtp.extraConfig = { lib, ... }: {
     defaults.services.foo.backend = "smtp";
     nodes.smtpserver = { … };
   };
@@ -593,17 +593,17 @@ The following example produces the 6 test derivations that form the Cartesian pr
 
 ```nix
 { backend, testsuite, ... }: {
-  matrix.backend.choice.smtp.module = { … };
-  matrix.backend.choice.rest.module = { … };
+  matrix.backend.choice.smtp.extraConfig = { … };
+  matrix.backend.choice.rest.extraConfig = { … };
 
   matrix.testsuite.choice = {
-    login-and-basics.module = {
+    login-and-basics.extraConfig = {
       testScript = …;
     };
-    transactions.module = {
+    transactions.extraConfig = {
       testScript = …;
     };
-    advanced-use-cases.module = {
+    advanced-use-cases.extraConfig = {
       testScript = …;
     };
   };
@@ -616,7 +616,7 @@ The following example produces the 6 test derivations that form the Cartesian pr
 
 ### Using variables from the right scope {#sec-nixos-test-matrix-scope}
 
-The decision making process of the test framework works by evaluating multiple nodes of a decision tree whose edges are defined by the `matrix.<...>.module` option.
+The decision making process of the test framework works by evaluating multiple nodes of a decision tree whose edges are defined by the `matrix.<...>.extraConfig` option.
 
 This means that when you are defining values in `matrix.*` and you reference the module arguments, those module arguments come from a node of the decision tree where the decision has _not_ been made yet.
 
@@ -624,17 +624,17 @@ For example, the following does not work:
 
 ```nix
 { foo, ... }: {
-  matrix.foo.choice.qux.module = {
+  matrix.foo.choice.qux.extraConfig = {
     config.testScript = foo;
   };
 }
 ```
 
-The reason is that `matrix.foo.choice.qux.module.something` refers to a module argument at the root, where `foo` is undecided. To fix this, reference the module argument at its own level of the decision tree:
+The reason is that `matrix.foo.choice.qux.extraConfig.something` refers to a module argument at the root, where `foo` is undecided. To fix this, reference the module argument at its own level of the decision tree:
 
 ```nix
 { ... }: {
-  matrix.foo.choice.qux.module =
+  matrix.foo.choice.qux.extraConfig =
     { foo, ... }: {
       config.testScript = foo;
     };
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index ab00e4d8500f..a0e6a5b9693c 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -14,7 +14,7 @@ let
         description = ''
           An attribute set where each attribute name corresponds to a choice; a single outcome of a decision.
 
-          When you define `matrix.foo.choice.bar`, it creates a copy of the test configuration inside `matrix.foo.choice.bar.module`, where the module argument `foo` will be set to `bar`.
+          When you define `matrix.foo.choice.bar`, it creates a copy of the test configuration inside `matrix.foo.choice.bar.extraConfig`, where the module argument `foo` will be set to `bar`.
 
           `runTest` will traverse all matrix choices, so that in all the final test configurations it returns, a choice for `foo` has been made.
         '';
@@ -25,7 +25,7 @@ let
           decisions to make first.
 
           Instead of reading for example
-          `matrix.bar.choice.qux.module.matrix.foo.choice.xyz`,
+          `matrix.bar.choice.qux.extraConfig.matrix.foo.choice.xyz`,
           you can define
 
           ```
@@ -33,7 +33,7 @@ let
           ```
 
           so that `runTest` will read
-          `matrix.foo.choice.xyz.module.matrix.bar.choice.qux` instead.
+          `matrix.foo.choice.xyz.extraConfig.matrix.bar.choice.qux` instead.
 
           This would usually amount to the same thing, unless you want the set
           of `choice` attributes to be affected by the value of `foo`, which
@@ -76,9 +76,9 @@ let
 
               # Neither choice module will be applied when static linking is enabled.
               # If static linking does need some extra settings, set them in
-              # `matrix.linking.choice.static.module` instead.
-              choice.rest.module = ...;
-              choice.smtp.module = ...;
+              # `matrix.linking.choice.static.extraConfig` instead.
+              choice.rest.extraConfig = ...;
+              choice.smtp.extraConfig = ...;
             };
           }
           ```
@@ -110,7 +110,7 @@ let
               # The SMTP backend does not support transactions.
               enable = backend != "smtp";
 
-              module = ...;
+              extraConfig = ...;
             };
             matrix.testsuite.choice.login = ...;
           }
@@ -119,7 +119,7 @@ let
         type = types.bool;
         default = true;
       };
-      module = mkOption {
+      extraConfig = mkOption {
         description = mdDoc ''
           The effects of making a choice. You can specify any test-level option here.
 
@@ -198,7 +198,7 @@ in
         This option constructs a hierarchy of options, where each decision to be made is represented by `<...>.matrix.<name>`.
         These options themselves contain `choice.<name>`, which represent the possible values for each decision.
 
-        The `module` submodule is special, because it duplicates and extends the entire test configuration that existed before making the decision.
+        The `extraConfig` submodule is special, because it duplicates and extends the entire test configuration that existed before making the decision.
         When you define option values in it, those will only apply when `runTest` reads that specific choice.
 
         For a more hands-on introduction, see [Constructing a test matrix](#sec-nixos-test-matrix).
@@ -290,7 +290,7 @@ in
             by adding the module parameter to the submodule definition itself.
             For example:
 
-                matrix.foo.choice.bar.module = { config, lib, ${k}, ... }: {
+                matrix.foo.choice.bar.extraConfig = { config, lib, ${k}, ... }: {
                   xyz = f ${k};
                 }
 
@@ -328,7 +328,7 @@ in
         lib.recurseIntoAttrs
           (
             lib.mapAttrs'
-              (k: v: lib.nameValuePair "${nextDecision}-${k}" v.module.result)
+              (k: v: lib.nameValuePair "${nextDecision}-${k}" v.extraConfig.result)
               (lib.filterAttrs
                 (k: v: v.enable)
                 config.matrix.${nextDecision}.choice
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 42c4817cc391..2aa81d95f6ae 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -6,8 +6,8 @@
     maintainers = [ eelco ];
   };
 
-  matrix.variation.choice.plain.module = { };
-  matrix.variation.choice.networkd.module = {
+  matrix.variation.choice.plain.extraConfig = { };
+  matrix.variation.choice.networkd.extraConfig = {
     defaults.networking = {
       useNetworkd = true;
       useDHCP = false;
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index 1952f11e012d..5130080e9480 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -49,10 +49,10 @@ in
   };
 
   matrix.version.choice = {
-    cassandra_2_1.module = { _module.args.testPackage = pkgs.cassandra_2_1; };
-    cassandra_2_2.module = { _module.args.testPackage = pkgs.cassandra_2_2; };
-    cassandra_3_0.module = { _module.args.testPackage = pkgs.cassandra_3_0; };
-    cassandra_3_11.module = { _module.args.testPackage = pkgs.cassandra_3_11; };
+    cassandra_2_1.extraConfig = { _module.args.testPackage = pkgs.cassandra_2_1; };
+    cassandra_2_2.extraConfig = { _module.args.testPackage = pkgs.cassandra_2_2; };
+    cassandra_3_0.extraConfig = { _module.args.testPackage = pkgs.cassandra_3_0; };
+    cassandra_3_11.extraConfig = { _module.args.testPackage = pkgs.cassandra_3_11; };
   };
 
   defaults = {
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 9876044d2b37..731253614b30 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -71,14 +71,14 @@ in {
   defaults.networking.useNetworkd = lib.mkForce networkd;
   name = "networking-${testcase}-${implementation}";
 
-  matrix.implementation.choice.networkd.module = { ... }: {
+  matrix.implementation.choice.networkd.extraConfig = { ... }: {
     _module.args.networkd = true;
   };
-  matrix.implementation.choice.scripted.module = { ... }: {
+  matrix.implementation.choice.scripted.extraConfig = { ... }: {
     _module.args.networkd = false;
   };
   matrix.testcase.choice = {
-    loopback.module = {
+    loopback.extraConfig = {
       nodes.client = { pkgs, ... }: {
         networking.useDHCP = false;
       };
@@ -90,7 +90,7 @@ in {
         assert "inet6 ::1/128" in loopback_addresses
       '';
     };
-    static.module = {
+    static.extraConfig = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
@@ -143,7 +143,7 @@ in {
               client.wait_until_succeeds("ping -c 1 fd00:1234:5678:3::1")
         '';
     };
-    routeType.module = {
+    routeType.extraConfig = {
       nodes.client = { pkgs, ... }: {
         networking = {
           useDHCP = false;
@@ -160,7 +160,7 @@ in {
         client.succeed("ip -4 route list table local | grep 'local 192.168.1.127'")
       '';
     };
-    dhcpDefault.module = {
+    dhcpDefault.extraConfig = {
       nodes.router = router;
       nodes.client = { lib, ... }: {
         # Disable test driver default config
@@ -178,7 +178,7 @@ in {
         client.succeed("ping -c 1 192.168.1.2")
       '';
     };
-    dhcpSimple.module = {
+    dhcpSimple.extraConfig = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
@@ -232,7 +232,7 @@ in {
               router.wait_until_succeeds("ping -c 1 fd00:1234:5678:2::2")
         '';
     };
-    dhcpOneIf.module = {
+    dhcpOneIf.extraConfig = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
@@ -275,7 +275,7 @@ in {
               router.fail("ping -c 1 192.168.2.2")
         '';
     };
-    bond.module = let
+    bond.extraConfig = let
       node = address: { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
         networking = {
@@ -313,7 +313,7 @@ in {
                   client.succeed('grep -q "Bonding Mode: IEEE 802.3ad Dynamic link aggregation" /proc/net/bonding/bond0')
         '';
     };
-    bridge.module = let
+    bridge.extraConfig = let
       node = { address, vlan }: { pkgs, ... }: {
         virtualisation.vlans = [ vlan ];
         networking = {
@@ -358,7 +358,7 @@ in {
               router.wait_until_succeeds("ping -c 1 192.168.1.3")
         '';
     };
-    macvlan.module = {
+    macvlan.extraConfig = {
       nodes.router = router;
       nodes.client = { pkgs, ... }: {
         environment.systemPackages = [ pkgs.iptables ]; # to debug firewall rules
@@ -412,7 +412,7 @@ in {
               router.wait_until_succeeds("ping -c 1 192.168.1.3")
         '';
     };
-    fou.module = {
+    fou.extraConfig = {
       nodes.machine = { ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -456,7 +456,7 @@ in {
           } in fous, "fou4 exists"
         '';
     };
-    sit.module = let
+    sit.extraConfig = let
       node = { address4, remote, address6 }: { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -517,7 +517,7 @@ in {
               client2.wait_until_succeeds("ping -c 1 fc00::2")
         '';
     };
-    gre.module = let
+    gre.extraConfig = let
       node = { pkgs, ... }: {
         networking = {
           useDHCP = false;
@@ -627,7 +627,7 @@ in {
               assert links[0]['linkinfo']['info_data']['ttl'] == 255, "ttl not set for gre6Tunnel"
         '';
     };
-    vlan.module = let
+    vlan.extraConfig = let
       node = address: { pkgs, ... }: {
         #virtualisation.vlans = [ 1 ];
         networking = {
@@ -658,7 +658,7 @@ in {
               client2.succeed("ip addr show dev vlan >&2")
         '';
     };
-    vlan-ping.module = let
+    vlan-ping.extraConfig = let
         baseIP = number: "10.10.10.${number}";
         vlanIP = number: "10.1.1.${number}";
         baseInterface = "eth1";
@@ -697,7 +697,7 @@ in {
               server.succeed("ping -I ${vlanInterface} -c 1 ${vlanIP clientNodeNum}")
         '';
     };
-    virtual.module = {
+    virtual.extraConfig = {
       nodes.machine = {
         networking.useDHCP = false;
         networking.interfaces.tap0 = {
@@ -755,7 +755,7 @@ in {
             ), "Some virtual interface has not been properly cleaned:\n{}".format(residue)
       '';
     };
-    privacy.module = {
+    privacy.extraConfig = {
       nodes.router = { ... }: {
         virtualisation.vlans = [ 1 ];
         boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
@@ -835,7 +835,7 @@ in {
               )
         '';
     };
-    routes.module = {
+    routes.extraConfig = {
       nodes.machine = {
         networking.useDHCP = false;
         networking.interfaces.eth0 = {
@@ -914,7 +914,7 @@ in {
             ), "The IPv6 routing table has not been properly cleaned:\n{}".format(ipv6Residue)
       '';
     };
-    rename.module = {
+    rename.extraConfig = {
       nodes.machine = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -939,7 +939,7 @@ in {
       nodes = { };
     # even with disabled networkd, systemd.network.links should work
     # (as it's handled by udev, not networkd)
-    link.module = {
+    link.extraConfig = {
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
@@ -960,7 +960,7 @@ in {
         assert "mtu 1442" in client.succeed("ip l show dev foo")
       '';
     };
-    wlanInterface.module = let
+    wlanInterface.extraConfig = let
       testMac = "06:00:00:00:02:00";
     in {
       nodes.machine = { pkgs, ... }: {
