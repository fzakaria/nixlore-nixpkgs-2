From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pihole-ftl: init
Date: Thu, 31 Dec 2020 16:03:00 +0000
Message-ID: <108055.patch.53ae1b27db83@nixpkgs.nixlore.dev>
In-Reply-To: <108055@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055/commits/53ae1b27db8323fb0729b60525db4a99d81b1d47
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/pihole-ftl.nix        | 107 ++++++++++++++++++
 nixos/tests/pihole-ftl.nix                    |  17 +++
 3 files changed, 125 insertions(+)
 create mode 100644 nixos/modules/services/networking/pihole-ftl.nix
 create mode 100644 nixos/tests/pihole-ftl.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 121696b17b81..5731aa633ba0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -769,6 +769,7 @@
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
   ./services/networking/pdnsd.nix
+  ./services/networking/pihole-ftl.nix
   ./services/networking/pixiecore.nix
   ./services/networking/pleroma.nix
   ./services/networking/polipo.nix
diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
new file mode 100644
index 000000000000..584f7c3c3d1c
--- /dev/null
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -0,0 +1,107 @@
+{ pkgs
+, lib
+, config
+, ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.pihole-ftl;
+  stateDir = "/etc/pihole";
+  confFile = "${stateDir}/pihole-FTL.conf";
+  logFile = "/var/log/pihole-FTL.log";
+  confText = pkgs.writeText "pihole-FTL.conf" cfg.config;
+
+in
+{
+
+  options.services.pihole-ftl = {
+    enable = mkEnableOption "Pi-hole FTL";
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Open ports in the firewall for Pi-hole FTL.";
+    };
+
+    config = mkOption {
+      type = types.lines;
+      default = "";
+      description = "Configuration file content for Pi-hole FTL.";
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.pihole-ftl;
+      defaultText = "pkgs.pihole-ftl";
+      description = "Pi-hole FTL package to use.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = !config.services.dnsmasq.enable;
+        message = "pihole-ftl conflicts with dnsmasq";
+      }
+    ];
+
+    systemd.tmpfiles.rules = [
+      "d ${stateDir} 0700 pihole pihole - -"
+      "L+ ${confFile} - - - - ${confText}"
+      "f ${logFile} 0700 pihole pihole - -"
+    ];
+
+    systemd.services.pihole-ftl = {
+      description = "Pi-hole FTL";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        User = "pihole";
+        Group = "pihole";
+        AmbientCapabilities = [
+          "CAP_NET_BIND_SERVICE"
+          "CAP_NET_RAW"
+          "CAP_NET_ADMIN"
+          "CAP_SYS_NICE"
+        ];
+        ExecStart = "${cfg.package}/bin/pihole-FTL no-daemon";
+        Restart = "on-failure";
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        DevicePolicy = "closed";
+        ProtectSystem = "strict";
+        ProtectHome = "read-only";
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ReadWritePaths = [ stateDir logFile ];
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedUDPPorts = [ 53 ];
+      allowedTCPPorts = [ 53 ];
+    };
+
+    users.users.pihole = {
+      group = "pihole";
+      isSystemUser = true;
+    };
+
+    users.groups.pihole = { };
+  };
+}
diff --git a/nixos/tests/pihole-ftl.nix b/nixos/tests/pihole-ftl.nix
new file mode 100644
index 000000000000..c8249a404113
--- /dev/null
+++ b/nixos/tests/pihole-ftl.nix
@@ -0,0 +1,17 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+  with lib;
+
+  {
+    name = "pihole-ftl";
+    meta.maintainers = with maintainers; [ jamiemagee ];
+
+    nodes.machine = { pkgs, ... }: { services.pihole-ftl.enable = true; };
+
+    testScript = ''
+      machine.start()
+      machine.wait_for_unit("pihole-ftl.service")
+      machine.wait_for_open_port(53)
+      machine.wait_for_file("/etc/pihole/pihole-FTL.conf")
+    '';
+  })
