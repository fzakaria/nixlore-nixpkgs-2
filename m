From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/realmd: init at 0.17.0
Date: Mon, 11 Jul 2022 19:14:49 +0000
Message-ID: <181145.patch.0f3c07d6d749@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145/commits/0f3c07d6d749b90b85f37396a79e59c05c43b0dd
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/services/admin/realmd.nix | 49 +++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/services/admin/realmd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2a6ca202024b..1da177ad54e6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -323,6 +323,7 @@
   ./services/admin/pgadmin.nix
   ./services/admin/salt/master.nix
   ./services/admin/salt/minion.nix
+  ./services/admin/realmd.nix
   ./services/amqp/activemq/default.nix
   ./services/amqp/rabbitmq.nix
   ./services/audio/alsa.nix
diff --git a/nixos/modules/services/admin/realmd.nix b/nixos/modules/services/admin/realmd.nix
new file mode 100644
index 000000000000..122d4006f09a
--- /dev/null
+++ b/nixos/modules/services/admin/realmd.nix
@@ -0,0 +1,49 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pkg = pkgs.realmd;
+  cfg = config.services.realmd;
+in
+{
+  options.services.realmd = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable the realmd service which allows using `realm` to join
+        machines to AD/LDAP domains.
+      '';
+    };
+
+    configText = mkOption {
+      type = types.lines;
+      default = "";
+      description = "The verbatim contents of config file /etc/realmd.conf";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.realmd pkgs.oddjob pkgs.adcli ];
+    systemd.packages = [ pkgs.realmd pkgs.oddjob pkgs.packagekit ];
+
+    systemd.services.realmd = {
+      wantedBy = ["multi-user.target"];
+      after = ["network.target"];
+      description = "Realm and Domain Configuration";
+      enable = true;
+      documentation = ["man:realm(8)" "man:realmd.conf(5)"];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.freedesktop.realmd";
+        ExecStart = "${pkgs.realmd}/libexec/realmd";
+      };
+    };
+
+    environment.etc."realmd.conf" = {
+      target = "realmd.conf";
+      source = pkgs.writeText "realmd.conf" "${cfg.configText}";
+    };
+  };
+}
