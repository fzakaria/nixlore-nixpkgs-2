From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos: make tests use `evalSystemConfiguration`
Date: Tue, 14 Mar 2023 03:48:52 +0000
Message-ID: <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/b9a7ee3b507622ce6dffbd783c810e6931b431e4
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix               | 41 +++++++++++++----------
 nixos/modules/misc/documentation/test.nix |  4 +--
 nixos/tests/all-tests.nix                 | 39 ++++++++++++---------
 nixos/tests/boot.nix                      | 15 +++++----
 nixos/tests/containers-imperative.nix     |  4 +--
 nixos/tests/ec2.nix                       |  7 ++--
 nixos/tests/hibernate.nix                 |  9 +++--
 nixos/tests/image-contents.nix            |  5 +--
 nixos/tests/openstack-image.nix           |  7 ++--
 nixos/tests/sourcehut.nix                 | 13 ++++---
 nixos/tests/systemd-machinectl.nix        | 10 +++---
 nixos/tests/virtualbox.nix                |  7 ++--
 12 files changed, 96 insertions(+), 65 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index c538ab468c52..9c0880f90540 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -3,27 +3,34 @@ testModuleArgs@{ config, lib, hostPkgs, nodes, ... }:
 let
   inherit (lib) mkOption mkForce optional types mapAttrs mkDefault mdDoc;
 
+  inherit (import ../.. {}) evalSystemConfiguration baseModules;
+
   system = hostPkgs.stdenv.hostPlatform.system;
 
+  testModules = [
+    ./nixos-test-base.nix
+    { key = "nodes"; _module.args.nodes = config.nodesCompat; }
+    ({ config, ... }:
+      {
+        virtualisation.qemu.package = testModuleArgs.config.qemu.package;
+
+        # Ensure we do not use aliases. Ideally this is only set
+        # when the test framework is used by Nixpkgs NixOS tests.
+        nixpkgs.config.allowAliases = false;
+      })
+    testModuleArgs.config.extraBaseModules
+  ];
+
   baseOS =
-    import ../eval-config.nix {
-      inherit system;
+    evalSystemConfiguration {
       inherit (config.node) specialArgs;
-      modules = [ config.defaults ];
-      baseModules = (import ../../modules/module-list.nix) ++
-        [
-          ./nixos-test-base.nix
-          { key = "nodes"; _module.args.nodes = config.nodesCompat; }
-          ({ config, ... }:
-            {
-              virtualisation.qemu.package = testModuleArgs.config.qemu.package;
-
-              # Ensure we do not use aliases. Ideally this is only set
-              # when the test framework is used by Nixpkgs NixOS tests.
-              nixpkgs.config.allowAliases = false;
-            })
-          testModuleArgs.config.extraBaseModules
-        ];
+      modules = [
+        { nixpkgs = { inherit system; }; }
+        config.defaults
+        testModules
+        # TODO (during review): clarify what contract is being actually consumed here (and replace this line with an explanation)
+        { _module.args.baseModules = lib.mkForce (baseModules ++ testModules); }
+      ];
     };
 
 
diff --git a/nixos/modules/misc/documentation/test.nix b/nixos/modules/misc/documentation/test.nix
index dd1588abdb43..509c850c2a87 100644
--- a/nixos/modules/misc/documentation/test.nix
+++ b/nixos/modules/misc/documentation/test.nix
@@ -1,7 +1,7 @@
-{ nixosLib, pkgsModule, runCommand }:
+{ evalModules, pkgsModule, runCommand }:
 
 let
-  sys = nixosLib.evalModules rec {
+  sys = evalModules rec {
     modules = [
       pkgsModule
       ../documentation.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0c3310cabe42..1bb2c8926023 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -36,12 +36,21 @@ let
     if elem system systems then handleTest path args
     else {};
 
-  nixosLib = import ../lib {
+  nixosLibExperimental = import ../lib {
     # Experimental features need testing too, but there's no point in warning
     # about it, so we enable the feature flag.
     featureFlags.minimalModules = {};
   };
-  evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
+  nixosLib = import ../lib {};
+
+  inherit
+    (nixosLibExperimental)
+    evalModules;
+  inherit
+    (nixosLib)
+    evalSystemConfiguration;
+
+  evalMinimalConfig = module: evalModules { modules = [ module ]; };
 
   inherit
     (rec {
@@ -99,7 +108,7 @@ in {
   bittorrent = handleTest ./bittorrent.nix {};
   blockbook-frontend = handleTest ./blockbook-frontend.nix {};
   blocky = handleTest ./blocky.nix {};
-  boot = handleTestOn ["x86_64-linux" "aarch64-linux"] ./boot.nix {};
+  boot = handleTestOn ["x86_64-linux" "aarch64-linux"] ./boot.nix { inherit evalSystemConfiguration; };
   bootspec = handleTestOn ["x86_64-linux"] ./bootspec.nix {};
   boot-stage1 = handleTest ./boot-stage1.nix {};
   borgbackup = handleTest ./borgbackup.nix {};
@@ -147,7 +156,7 @@ in {
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
   containers-extra_veth = handleTest ./containers-extra_veth.nix {};
   containers-hosts = handleTest ./containers-hosts.nix {};
-  containers-imperative = handleTest ./containers-imperative.nix {};
+  containers-imperative = handleTest ./containers-imperative.nix { inherit evalSystemConfiguration; };
   containers-ip = handleTest ./containers-ip.nix {};
   containers-macvlans = handleTest ./containers-macvlans.nix {};
   containers-names = handleTest ./containers-names.nix {};
@@ -183,7 +192,7 @@ in {
   docker-tools-cross = handleTestOn ["x86_64-linux" "aarch64-linux"] ./docker-tools-cross.nix {};
   docker-tools-overlay = handleTestOn ["x86_64-linux"] ./docker-tools-overlay.nix {};
   documize = handleTest ./documize.nix {};
-  documentation = pkgs.callPackage ../modules/misc/documentation/test.nix { inherit nixosLib; };
+  documentation = pkgs.callPackage ../modules/misc/documentation/test.nix { inherit evalModules; };
   doh-proxy-rust = handleTest ./doh-proxy-rust.nix {};
   dokuwiki = handleTest ./dokuwiki.nix {};
   dolibarr = handleTest ./dolibarr.nix {};
@@ -191,8 +200,8 @@ in {
   dovecot = handleTest ./dovecot.nix {};
   drbd = handleTest ./drbd.nix {};
   earlyoom = handleTestOn ["x86_64-linux"] ./earlyoom.nix {};
-  ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-config or {};
-  ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-nixops or {};
+  ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix { inherit evalSystemConfiguration; }).boot-ec2-config or {};
+  ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix { inherit evalSystemConfiguration; }).boot-ec2-nixops or {};
   ecryptfs = handleTest ./ecryptfs.nix {};
   fscrypt = handleTest ./fscrypt.nix {};
   ejabberd = handleTest ./xmpp/ejabberd.nix {};
@@ -290,8 +299,8 @@ in {
   # 9pnet_virtio used to mount /nix partition doesn't support
   # hibernation. This test happens to work on x86_64-linux but
   # not on other platforms.
-  hibernate = handleTestOn ["x86_64-linux"] ./hibernate.nix {};
-  hibernate-systemd-stage-1 = handleTestOn ["x86_64-linux"] ./hibernate.nix { systemdStage1 = true; };
+  hibernate = handleTestOn ["x86_64-linux"] ./hibernate.nix { inherit evalSystemConfiguration; };
+  hibernate-systemd-stage-1 = handleTestOn ["x86_64-linux"] ./hibernate.nix { systemdStage1 = true; inherit evalSystemConfiguration; };
   hitch = handleTest ./hitch {};
   hledger-web = handleTest ./hledger-web.nix {};
   hocker-fetchdocker = handleTest ./hocker-fetchdocker {};
@@ -500,11 +509,11 @@ in {
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix {};
   openssh = handleTest ./openssh.nix {};
   octoprint = handleTest ./octoprint.nix {};
-  openstack-image-metadata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).metadata or {};
-  openstack-image-userdata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).userdata or {};
+  openstack-image-metadata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {inherit evalSystemConfiguration;}).metadata or {};
+  openstack-image-userdata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {inherit evalSystemConfiguration;}).userdata or {};
   opentabletdriver = handleTest ./opentabletdriver.nix {};
   owncast = handleTest ./owncast.nix {};
-  image-contents = handleTest ./image-contents.nix {};
+  image-contents = handleTest ./image-contents.nix { inherit evalSystemConfiguration; };
   orangefs = handleTest ./orangefs.nix {};
   os-prober = handleTestOn ["x86_64-linux"] ./os-prober.nix {};
   osrm-backend = handleTest ./osrm-backend.nix {};
@@ -621,7 +630,7 @@ in {
   solanum = handleTest ./solanum.nix {};
   solr = handleTest ./solr.nix {};
   sonarr = handleTest ./sonarr.nix {};
-  sourcehut = handleTest ./sourcehut.nix {};
+  sourcehut = handleTest ./sourcehut.nix { inherit evalSystemConfiguration; };
   spacecookie = handleTest ./spacecookie.nix {};
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark {};
   sqlite3-to-mysql = handleTest ./sqlite3-to-mysql.nix {};
@@ -663,7 +672,7 @@ in {
   systemd-initrd-swraid = handleTest ./systemd-initrd-swraid.nix {};
   systemd-initrd-vconsole = handleTest ./systemd-initrd-vconsole.nix {};
   systemd-journal = handleTest ./systemd-journal.nix {};
-  systemd-machinectl = handleTest ./systemd-machinectl.nix {};
+  systemd-machinectl = handleTest ./systemd-machinectl.nix { inherit evalSystemConfiguration; };
   systemd-networkd = handleTest ./systemd-networkd.nix {};
   systemd-networkd-dhcpserver = handleTest ./systemd-networkd-dhcpserver.nix {};
   systemd-networkd-dhcpserver-static-leases = handleTest ./systemd-networkd-dhcpserver-static-leases.nix {};
@@ -735,7 +744,7 @@ in {
   vengi-tools = handleTest ./vengi-tools.nix {};
   victoriametrics = handleTest ./victoriametrics.nix {};
   vikunja = handleTest ./vikunja.nix {};
-  virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
+  virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix { inherit evalSystemConfiguration; };
   vscodium = discoverTests (import ./vscodium.nix);
   vsftpd = handleTest ./vsftpd.nix {};
   warzone2100 = handleTest ./warzone2100.nix {};
diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ec2a9f6527c9..fc70a5e22b8c 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  pkgs ? import ../.. { inherit system config; },
+  evalSystemConfiguration ? (import ../lib {}).evalSystemConfiguration
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -10,18 +11,18 @@ let
   qemu-common = import ../lib/qemu-common.nix { inherit (pkgs) lib pkgs; };
 
   iso =
-    (import ../lib/eval-config.nix {
-      inherit system;
+    (evalSystemConfiguration  {
       modules = [
+        { nixpkgs = { inherit system; }; }
         ../modules/installer/cd-dvd/installation-cd-minimal.nix
         ../modules/testing/test-instrumentation.nix
       ];
     }).config.system.build.isoImage;
 
   sd =
-    (import ../lib/eval-config.nix {
-      inherit system;
+    (evalSystemConfiguration {
       modules = [
+        { nixpkgs = { inherit system; }; }
         ../modules/installer/sd-card/sd-image-x86_64.nix
         ../modules/testing/test-instrumentation.nix
         { sdImage.compressImage = false; }
@@ -57,12 +58,12 @@ let
 
   makeNetbootTest = name: extraConfig:
     let
-      config = (import ../lib/eval-config.nix {
-          inherit system;
+      config = (evalSystemConfiguration {
           modules =
             [ ../modules/installer/netboot/netboot.nix
               ../modules/testing/test-instrumentation.nix
               { key = "serial"; }
+              { nixpkgs = { inherit system; }; }
             ];
         }).config;
       ipxeBootDir = pkgs.symlinkJoin {
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index 3007efaf8871..b31b9d191ab4 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
+import ./make-test-python.nix ({ pkgs, lib, evalSystemConfiguration, ... }: {
   name = "containers-imperative";
   meta = {
     maintainers = with lib.maintainers; [ aristid aszlig eelco kampfschlaefer ];
@@ -17,7 +17,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       # Make sure we always have all the required dependencies for creating a
       # container available within the VM, because we don't have network access.
       virtualisation.additionalPaths = let
-        emptyContainer = import ../lib/eval-config.nix {
+        emptyContainer = evalSystemConfiguration {
           modules = lib.singleton {
             nixpkgs = { inherit (config.nixpkgs) localSystem; };
 
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index e649761d029d..1a7534b8c67e 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  pkgs ? import ../.. { inherit system config; },
+  evalSystemConfiguration ? (import ../lib {}).evalSystemConfiguration
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -9,9 +10,9 @@ with pkgs.lib;
 with import common/ec2.nix { inherit makeTest pkgs; };
 
 let
-  imageCfg = (import ../lib/eval-config.nix {
-    inherit system;
+  imageCfg = (evalSystemConfiguration {
     modules = [
+      { nixpkgs = { inherit system; }; }
       ../maintainers/scripts/ec2/amazon-image.nix
       ../modules/testing/test-instrumentation.nix
       ../modules/profiles/qemu-guest.nix
diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index cb75322ca5f9..67b3bcea8115 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -3,6 +3,7 @@
 { system ? builtins.currentSystem
 , config ? {}
 , pkgs ? import ../.. { inherit system config; }
+, evalSystemConfiguration ? (import ../lib {}).evalSystemConfiguration
 , systemdStage1 ? false
 }:
 
@@ -37,9 +38,11 @@ let
       emergencyAccess = true;
     };
   };
-  installedSystem = (import ../lib/eval-config.nix {
-    inherit system;
-    modules = [ installedConfig ];
+  installedSystem = (evalSystemConfiguration {
+    modules = [
+      { nixpkgs = { inherit system; }; }
+      installedConfig
+    ];
   }).config.system.build.toplevel;
 in makeTest {
   name = "hibernate";
diff --git a/nixos/tests/image-contents.nix b/nixos/tests/image-contents.nix
index 90908968a7e2..28f160868133 100644
--- a/nixos/tests/image-contents.nix
+++ b/nixos/tests/image-contents.nix
@@ -2,6 +2,7 @@
 # including its user, group, and mode attributes.
 { system ? builtins.currentSystem,
   config ? {},
+  evalSystemConfiguration ? (import ../lib {}).evalSystemConfiguration,
   pkgs ? import ../.. { inherit system config; }
 }:
 
@@ -11,9 +12,9 @@ with pkgs.lib;
 with import common/ec2.nix { inherit makeTest pkgs; };
 
 let
-  config = (import ../lib/eval-config.nix {
-    inherit system;
+  config = (evalSystemConfiguration {
     modules = [
+      { nixpkgs = { inherit system; }; }
       ../modules/testing/test-instrumentation.nix
       ../modules/profiles/qemu-guest.nix
       {
diff --git a/nixos/tests/openstack-image.nix b/nixos/tests/openstack-image.nix
index 0b57dfb8e7eb..56aab458a3c8 100644
--- a/nixos/tests/openstack-image.nix
+++ b/nixos/tests/openstack-image.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  pkgs ? import ../.. { inherit system config; },
+  evalSystemConfiguration ? (import ../lib {}).evalSystemConfiguration
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -9,12 +10,12 @@ with pkgs.lib;
 with import common/ec2.nix { inherit makeTest pkgs; };
 
 let
-  image = (import ../lib/eval-config.nix {
-    inherit system;
+  image = (evalSystemConfiguration {
     modules = [
       ../maintainers/scripts/openstack/openstack-image.nix
       ../modules/testing/test-instrumentation.nix
       ../modules/profiles/qemu-guest.nix
+      { nixpkgs = { inherit system; }; }
       {
         # Needed by nixos-rebuild due to lack of network access.
         system.extraDependencies = with pkgs; [
diff --git a/nixos/tests/sourcehut.nix b/nixos/tests/sourcehut.nix
index 87e6d82bdd8f..fb9d75e99ded 100644
--- a/nixos/tests/sourcehut.nix
+++ b/nixos/tests/sourcehut.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }:
+import ./make-test-python.nix ({ pkgs, lib, evalSystemConfiguration, ... }:
 let
   domain = "sourcehut.localdomain";
 
@@ -91,9 +91,14 @@ let
             timeout = 0;
           };
         };
-        config = (import (pkgs.path + "/nixos/lib/eval-config.nix") {
-          inherit pkgs; modules = [ qemuConfig ];
-          system = "x86_64-linux";
+        config = (evalSystemConfiguration {
+          modules = [
+            {
+              _module.args = { inherit pkgs; };
+              nixpkgs.system = "x86_64-linux";
+            }
+            qemuConfig
+          ];
         }).config;
       in
       import (pkgs.path + "/nixos/lib/make-disk-image.nix") {
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index b8ed0c33e8e4..c563ed220728 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ pkgs, ... }:
+import ./make-test-python.nix ({ pkgs, evalSystemConfiguration, ... }:
   let
 
     container = {
@@ -17,9 +17,11 @@ import ./make-test-python.nix ({ pkgs, ... }:
       imports = [ ../modules/profiles/minimal.nix ];
     };
 
-    containerSystem = (import ../lib/eval-config.nix {
-      inherit (pkgs) system;
-      modules = [ container ];
+    containerSystem = (evalSystemConfiguration {
+      modules = [
+        { nixpkgs = { inherit (pkgs) system; }; }
+        container
+      ];
     }).config.system.build.toplevel;
 
     containerName = "container";
diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 0be22bdcaea6..e1b14daa294b 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -3,7 +3,8 @@
   pkgs ? import ../.. { inherit system config; },
   debug ? false,
   enableUnfree ? false,
-  use64bitGuest ? true
+  use64bitGuest ? true,
+  evalSystemConfiguration ? (import ../lib {}).evalSystemConfiguration
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -94,9 +95,9 @@ let
   in if debug then "machine.execute(ru('${logcmd} & disown'))" else "pass";
 
   testVM = vmName: vmScript: let
-    cfg = (import ../lib/eval-config.nix {
-      system = if use64bitGuest then "x86_64-linux" else "i686-linux";
+    cfg = (evalSystemConfiguration {
       modules = [
+        { nixpkgs = if use64bitGuest then "x86_64-linux" else "i686-linux"; }
         ../modules/profiles/minimal.nix
         (testVMConfig vmName vmScript)
       ];
