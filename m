From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cloudflared-dns: init
Date: Wed, 08 Sep 2021 18:31:09 +0000
Message-ID: <137123.patch.9b9a66fb5767@nixpkgs.nixlore.dev>
In-Reply-To: <137123@nixpkgs.nixlore.dev>
References: <137123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137123/commits/9b9a66fb57674a48ff1fc6c3faf4bc9c857aba70
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/cloudflared-dns.nix   | 122 ++++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 nixos/modules/services/networking/cloudflared-dns.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df35a57d047f..e33495ab0db9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -696,6 +696,7 @@
   ./services/networking/blockbook-frontend.nix
   ./services/networking/charybdis.nix
   ./services/networking/cjdns.nix
+  ./services/networking/cloudflared-dns.nix
   ./services/networking/cntlm.nix
   ./services/networking/connman.nix
   ./services/networking/consul.nix
diff --git a/nixos/modules/services/networking/cloudflared-dns.nix b/nixos/modules/services/networking/cloudflared-dns.nix
new file mode 100644
index 000000000000..72b20675d34c
--- /dev/null
+++ b/nixos/modules/services/networking/cloudflared-dns.nix
@@ -0,0 +1,122 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.cloudflared-dns;
+  listenAddressParts = splitString ":" cfg.listenAddress;
+  opts = assert (builtins.length listenAddressParts) == 2;
+    [
+      "--metrics ${cfg.metricsAddress}"
+      "--max-upstream-conns ${toString cfg.maxUpstreamConnections}"
+      (concatStringsSep " " (map (ep: "--upstream ${toString ep}") cfg.upstreamEndpoints))
+      (concatStringsSep " " (map (ep: "--bootstrap ${toString ep}") cfg.bootstrapEndpoints))
+      "--address ${builtins.elemAt listenAddressParts 0}"
+      "--port ${builtins.elemAt listenAddressParts 1}"
+    ];
+  cmdline = "${cfg.package}/bin/cloudflared proxy-dns ${concatStringsSep " " opts}";
+in
+
+{
+  meta.maintainers = with lib.maintainers; [ ckie ];
+
+  options.services.cloudflared-dns = {
+    enable = mkEnableOption "Enables the cloudflared DNS-over-HTTPS proxying daemon";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.cloudflared;
+      description = "The cloudflared package to use.";
+    };
+
+    metricsAddress = mkOption {
+      type = types.str;
+      default = "localhost:43759";
+      description = "Listen address for metrics reporting.";
+    };
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = "localhost:53";
+      description = "Listen address for inbound traffic.";
+    };
+
+    maxUpstreamConnections = mkOption {
+      type = types.int;
+      default = 5;
+      description = "Maximum concurrent connections to upstream.";
+    };
+
+    upstreamEndpoints = mkOption {
+      type = types.listOf types.str;
+      default = [
+        "https://1.1.1.1/dns-query"
+        "https://1.0.0.1/dns-query"
+      ];
+      description = "Upstream endpoint URLs";
+    };
+
+    bootstrapEndpoints = mkOption {
+      type = types.listOf types.str;
+      default = [
+        "https://162.159.36.1/dns-query"
+        "https://162.159.46.1/dns-query"
+        "https://[2606:4700:4700::1111]/dns-query"
+        "https://[2606:4700:4700::1001]/dns-query"
+      ];
+      description = "Bootstrap endpoint URLs";
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.cloudflared-dns = {
+      description = "cloudflared DNS-over-HTTPS proxying daemon";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "networking.target" ];
+
+      serviceConfig =
+        {
+          ExecStart = cmdline;
+          Restart = "always";
+          DynamicUser = true;
+
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectSystem = "full";
+          DevicePolicy = "closed";
+          NoNewPrivileges = true;
+          CapabilityBoundingSet = "";
+          DeviceAllow = [ ];
+          ProtectControlGroups = true;
+          ProtectClock = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          RemoveIPC = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [ "~AF_UNIX" "~AF_NETLINK" ];
+          RestrictSUIDSGID = true;
+          RestrictRealtime = true;
+          LockPersonality = true;
+          SystemCallArchitectures = "native";
+          ProcSubset = "pid";
+          SystemCallFilter = [
+            "~@reboot"
+            "~@module"
+            "~@mount"
+            "~@swap"
+            "~@resources"
+            "~@cpu-emulation"
+            "~@obsolete"
+            "~@debug"
+            "~@privileged"
+          ];
+        };
+    };
+  };
+}
