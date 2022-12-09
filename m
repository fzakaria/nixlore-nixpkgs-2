From: "Leorize" <leorize+oss@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos: add configuration for firewalld
Date: Fri, 09 Dec 2022 22:43:42 +0000
Message-ID: <205380.patch.4c776820be79@nixpkgs.nixlore.dev>
In-Reply-To: <205380@nixpkgs.nixlore.dev>
References: <205380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205380/commits/4c776820be79dcc73a3d220801f297b443911f15
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/firewalld.nix | 59 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/firewalld.nix                     | 55 +++++++++++++++++
 .../networking/firewalld/default.nix          |  3 +
 5 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/services/networking/firewalld.nix
 create mode 100644 nixos/tests/firewalld.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dce6e878540d..c28f186025f7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -829,6 +829,7 @@
   ./services/networking/firewall.nix
   ./services/networking/firewall-iptables.nix
   ./services/networking/firewall-nftables.nix
+  ./services/networking/firewalld.nix
   ./services/networking/flannel.nix
   ./services/networking/freenet.nix
   ./services/networking/freeradius.nix
diff --git a/nixos/modules/services/networking/firewalld.nix b/nixos/modules/services/networking/firewalld.nix
new file mode 100644
index 000000000000..994d665e826c
--- /dev/null
+++ b/nixos/modules/services/networking/firewalld.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.firewalld;
+in
+{
+  options.services.firewalld = {
+    enable = lib.mkEnableOption (lib.mdDoc ''
+      Whether to enable DBus-enabled firewall daemon.
+
+      ::: {.warning}
+      Enabling this service WILL disable the existing NixOS
+      firewall! Default firewall rules provided by packages are not
+      considered at the moment.
+      :::
+    '');
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.firewalld;
+      defaultText = lib.literalExpression "pkgs.firewalld";
+      description = lib.mdDoc "The firewalld package to use.";
+    };
+
+    config = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = {};
+      example = {
+        DefaultZone = "drop";
+      };
+      description = lib.mdDoc ''
+        Each attribute in this set specifies an option in firewalld.conf.
+
+        If set to non-empty, the permanent configuration will be immutable and
+        cannot be modified via firewalld. The runtime configuration remains mutable.
+
+        Refer to [`firewalld.conf(5)`](https://firewalld.org/documentation/man-pages/firewalld.conf.html)
+        for available configuration options.
+      '';
+    };
+  };
+
+  config = lib.mkIf (cfg.enable) {
+    networking.firewall.enable = false;
+    security.polkit.enable = lib.mkDefault true;
+
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+
+    environment.etc."firewalld/firewalld.conf" = lib.mkIf (cfg.config != {}) {
+      text = lib.generators.toKeyValue {} cfg.config;
+    };
+
+    systemd.services.firewalld = {
+      aliases = [ "dbus-org.fedoraproject.FirewallD1.service" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8227f606d169..07aba894ebba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -218,6 +218,7 @@ in {
   firejail = handleTest ./firejail.nix {};
   firewall = handleTest ./firewall.nix { nftables = false; };
   firewall-nftables = handleTest ./firewall.nix { nftables = true; };
+  firewalld = handleTest ./firewalld.nix {};
   fish = handleTest ./fish.nix {};
   flannel = handleTestOn ["x86_64-linux"] ./flannel.nix {};
   fluentd = handleTest ./fluentd.nix {};
diff --git a/nixos/tests/firewalld.nix b/nixos/tests/firewalld.nix
new file mode 100644
index 000000000000..847c4108866d
--- /dev/null
+++ b/nixos/tests/firewalld.nix
@@ -0,0 +1,55 @@
+import ./make-test-python.nix {
+  name = "firewalld";
+
+  nodes = {
+    walled = {
+      services.firewalld.enable = true;
+      services.httpd.enable = true;
+      services.httpd.adminAddr = "foo@example.org";
+    };
+
+    open = {
+      services.firewalld = {
+        enable = true;
+        config.DefaultZone = "trusted";
+      };
+      services.httpd.enable = true;
+      services.httpd.adminAddr = "foo@example.org";
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    walled.wait_for_unit("firewalld");
+    walled.wait_for_unit("httpd")
+
+    open.wait_for_unit("network.target")
+
+    with subtest("enable denial logging"):
+      walled.succeed("firewall-cmd --set-log-denied=all")
+      walled.succeed("firewall-cmd --runtime-to-permanent")
+
+    with subtest("walled local httpd works"):
+      walled.succeed("curl -v http://localhost/ >&2")
+
+    with subtest("incoming connections are blocked"):
+      open.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
+
+    with subtest("outgoing connections are allowed"):
+      walled.succeed("curl -v http://open/ >&2")
+
+    with subtest("runtime configuration can be changed"):
+      walled.succeed("firewall-cmd --add-service=http")
+      open.succeed("curl -v http://walled/ >&2")
+
+    with subtest("runtime configuration are not permanent"):
+      walled.succeed("firewall-cmd --complete-reload")
+      open.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
+
+    with subtest("permanent configuration are permanent"):
+      walled.succeed("firewall-cmd --add-service=http --permanent")
+      walled.succeed("firewall-cmd --complete-reload")
+      open.succeed("curl -v http://walled/ >&2")
+  '';
+}
diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
index 80c76da24d66..5d0f08d912af 100644
--- a/pkgs/applications/networking/firewalld/default.nix
+++ b/pkgs/applications/networking/firewalld/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, nixosTests
 , autoreconfHook
 , bash
 , docbook_xml_dtd_42
@@ -103,6 +104,8 @@ stdenv.mkDerivation rec {
     wrapPythonProgramsIn "$out/share/firewalld/testsuite/python" "$out ${pythonPath}"
   '';
 
+  passthru.tests = nixosTests.firewalld;
+
   meta = with lib; {
     description = "Firewall daemon with D-Bus interface";
     homepage = "https://github.com/firewalld/firewalld";
