From: "Baitinq" <manuelpalenzuelamerino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duckdns: init
Date: Sun, 16 Oct 2022 16:51:09 +0000
Message-ID: <196297.patch.a4849b2b2d0b@nixpkgs.nixlore.dev>
In-Reply-To: <196297@nixpkgs.nixlore.dev>
References: <196297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196297/commits/a4849b2b2d0b7583acfcf30618f34ae6343e7915
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add duckdns (www.duckdns.org) module.

This module allows for the usage of the DuckDNS dynamic dns service. It
exposes the following options:

1. Subdomain: Duckdns subdomain to update.
2. Token: Duckdns token to use.
3. Timer: How often to run the systemd timer.
---
 nixos/modules/services/misc/duckdns.nix | 74 +++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 nixos/modules/services/misc/duckdns.nix

diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
new file mode 100644
index 000000000000..145df66c07d0
--- /dev/null
+++ b/nixos/modules/services/misc/duckdns.nix
@@ -0,0 +1,74 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.duckdns;
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.duckdns = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to enable the DuckDNS dynamic DNS service.
+        '';
+      };
+
+      subdomain = mkOption {
+        type = types.str;
+        example = "exampledomain";
+        description = lib.mdDoc ''
+          The DuckDNS subdomain to update.
+        '';
+      };
+
+      token = mkOption {
+        type = types.str;
+        example = "a7c4d0ad-114e-40ef-ba1d-d217904a50f2";
+        description = lib.mdDoc ''
+          DuckDNS token.
+        '';
+      };
+
+      timer = mkOption {
+        type = types.str;
+        default = "*:0/5";
+        description = lib.mdDoc ''
+          How often to run the DuckDNS update.
+          Formatted calendar event expressions (systemd.time(7)).
+          The default is 5m.
+        '';
+      };
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkgs.curl ];
+
+    systemd.services.duckdns = {
+      description = "DuckDNS dynamic DNS updater.";
+      serviceConfig.Type = "oneshot";
+      script = "echo url=\"https://www.duckdns.org/update?domains=${cfg.subdomain}&token=${cfg.token}&ip=\" | ${pkgs.curl}/bin/curl -k -K -";
+    };
+
+    systemd.timers.duckdns = {
+      wantedBy = [ "timers.target" ];
+      partOf = [ "duckdns.service" ];
+      timerConfig.OnCalendar = [ cfg.timer ];
+    };
+  };
+}
