From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/machine-info: init
Date: Tue, 05 Sep 2023 15:59:50 +0000
Message-ID: <253451.patch.e1952fe609b4@nixpkgs.nixlore.dev>
In-Reply-To: <253451@nixpkgs.nixlore.dev>
References: <253451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253451/commits/e1952fe609b4949eccca0d01a2f4b09034aa2ee5
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/219017
---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/misc/machine-info.nix           | 83 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/machine-info.nix                  | 32 +++++++
 5 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/misc/machine-info.nix
 create mode 100644 nixos/tests/machine-info.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 8b6f9a23ff535..b04b105137fad 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -201,6 +201,8 @@
 
 - A new option was added to the virtualisation module that enables specifying explicitly named network interfaces in QEMU VMs. The existing `virtualisation.vlans` is still supported for cases where the name of the network interface is irrelevant.
 
+- A new `environment.machineInfo` module allows setting common options in [`/etc/machine-info`](https://www.freedesktop.org/software/systemd/man/machine-info.html).
+
 - DocBook option documentation is no longer supported, all module documentation now uses markdown.
 
 - `buildGoModule` `go-modules` attrs have been renamed to `goModules`.
diff --git a/nixos/modules/misc/machine-info.nix b/nixos/modules/misc/machine-info.nix
new file mode 100644
index 0000000000000..431e8e7ed7eaa
--- /dev/null
+++ b/nixos/modules/misc/machine-info.nix
@@ -0,0 +1,83 @@
+{ config, lib, ... }:
+let
+  cfg = config.environment.machineInfo;
+
+  needsEscaping = s: builtins.match "[a-zA-Z0-9]+" s == null;
+  escapeIfNecessary = s: if needsEscaping s then ''"${lib.escape [ "\$" "\"" "\\" "\`" ] s}"'' else s;
+  attrsToText = attrs:
+    lib.concatLines (lib.mapAttrsToList
+      (name: value: "${name}=${escapeIfNecessary value}")
+      (lib.filterAttrs (_: value: value != null) attrs));
+
+  text = attrsToText {
+    PRETTY_HOSTNAME = cfg.prettyHostname;
+    ICON_NAME = cfg.iconName;
+    CHASSIS = cfg.chassis;
+    DEPLOYMENT = cfg.deployment;
+    LOCATION = cfg.location;
+    HARDWARE_VENDOR = cfg.hardwareVendor;
+    HARDWARE_MODEL = cfg.hardwareModel;
+  };
+
+  mkVarOption = description: lib.mkOption {
+    type = lib.types.nullOr lib.types.singleLineStr;
+    default = null;
+    description = lib.mdDoc description;
+  };
+in
+{
+  options.environment.machineInfo = {
+    prettyHostname = mkVarOption ''
+      A pretty human-readable machine identifier string. If possible, the
+      internet hostname as configured in {option}`networking.hostName` should
+      be kept similar to this one.
+    '';
+
+    iconName = mkVarOption ''
+      An icon identifying this machine according to the [XDG Icon Naming
+      Specification].
+
+      [XDG Icon Naming Specification]: https://specifications.freedesktop.org/icon-naming-spec/icon-naming-spec-latest.html
+    '';
+
+    chassis = mkVarOption ''
+      The chassis type. Currently, the following chassis types are defined:
+      "desktop", "laptop", "convertible", "server", "tablet", "handset",
+      "watch", and "embedded", as well as the special chassis types "vm" and
+      "container" for virtualized systems that lack an immediate physical
+      chassis.
+
+      Note that most systems allow detection of the chassis type automatically
+      (based on firmware information or suchlike). This setting should only be
+      used to override a misdetection or to manually configure the chassis
+      type where automatic detection is not available.
+    '';
+
+    deployment = mkVarOption ''
+      System deployment environment. One of the following is suggested:
+      "development", "integration", "staging", "production".
+    '';
+
+    location = mkVarOption ''
+      A free-form human-readable string that describes system location.
+    '';
+
+    hardwareVendor = mkVarOption ''
+      Specifies the hardware vendor. If unspecified, the hardware vendor set
+      in DMI or [hwdb] will be used.
+
+      [hwdb]: https://www.freedesktop.org/software/systemd/man/hwdb.html
+    '';
+
+    hardwareModel = mkVarOption ''
+      Specifies the hardware model. If unspecified, the hardware model set in
+      DMI or [hwdb] will be used.
+
+      [hwdb]: https://www.freedesktop.org/software/systemd/man/hwdb.html
+    '';
+  };
+
+  config = lib.mkIf (text != "") {
+    environment.etc.machine-info = { inherit text; };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index abe0847ade21e..f82e64dc41586 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -123,6 +123,7 @@
   ./misc/label.nix
   ./misc/lib.nix
   ./misc/locate.nix
+  ./misc/machine-info.nix
   ./misc/man-db.nix
   ./misc/mandoc.nix
   ./misc/meta.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e25552b7d637f..80536c5522efb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -450,6 +450,7 @@ in {
   lxd-image-server = handleTest ./lxd-image-server.nix {};
   #logstash = handleTest ./logstash.nix {};
   lorri = handleTest ./lorri/default.nix {};
+  machine-info = runTest ./machine-info.nix;
   maddy = discoverTests (import ./maddy { inherit handleTest; });
   maestral = handleTest ./maestral.nix {};
   magic-wormhole-mailbox-server = handleTest ./magic-wormhole-mailbox-server.nix {};
diff --git a/nixos/tests/machine-info.nix b/nixos/tests/machine-info.nix
new file mode 100644
index 0000000000000..e8a0619cd3d9f
--- /dev/null
+++ b/nixos/tests/machine-info.nix
@@ -0,0 +1,32 @@
+let
+  machineInfo = {
+    prettyHostname = "コンピュータ";
+    iconName = "computer-vm";
+    chassis = "vm";
+    deployment = "integration";
+    location = "Nixpkgs";
+    hardwareVendor = "NixOS";
+    hardwareModel = "tests";
+  };
+in
+{ lib, ... }: {
+  name = "machine-info";
+  meta.maintainers = [ lib.maintainers.tie ];
+
+  nodes.machine.environment = { inherit machineInfo; };
+
+  testScript = ''
+    import json
+
+    start_all()
+
+    machineInfo = json.loads(machine.succeed("hostnamectl --json=short"))
+    assert machineInfo["PrettyHostname"] == "${machineInfo.prettyHostname}"
+    assert machineInfo["IconName"] == "${machineInfo.iconName}"
+    assert machineInfo["Chassis"] == "${machineInfo.chassis}"
+    assert machineInfo["Deployment"] == "${machineInfo.deployment}"
+    assert machineInfo["Location"] == "${machineInfo.location}"
+    assert machineInfo["HardwareVendor"] == "${machineInfo.hardwareVendor}"
+    assert machineInfo["HardwareModel"] == "${machineInfo.hardwareModel}"
+  '';
+}
