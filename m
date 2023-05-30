From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hetzner-api-dyndns: init
Date: Tue, 30 May 2023 10:08:41 +0000
Message-ID: <234979.patch.a4ff9cffd596@nixpkgs.nixlore.dev>
In-Reply-To: <234979@nixpkgs.nixlore.dev>
References: <234979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234979/commits/a4ff9cffd59667a66711881afc1f4f0fb9936858
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  6 +-
 nixos/modules/module-list.nix                 |  1 +
 .../networking/hetzner-api-dyndns.nix         | 89 +++++++++++++++++++
 3 files changed, 93 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/networking/hetzner-api-dyndns.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 83fd6028ec6d..1c892b6ed2b7 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -6,16 +6,16 @@
 
 ## New Services {#sec-release-23.11-new-services}
 
-- Create the first release note entry in this section!
-
 - [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely. Available as [services.acme-dns](#opt-services.acme-dns.enable).
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+- [hetzner-api-dyndns](https://github.com/FarrowStrange/hetzner-api-dyndns), A small script to dynamically update DNS records using the Hetzner DNS-API. Available as [services.hetzner-api-dyndns](#opt-services.hetzner-api-dyndns.enable).
 
 - [river](https://github.com/riverwm/river), A dynamic tiling wayland compositor. Available as [programs.river](#opt-programs.river.enable).
 
 - [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites. Available as [services.sitespeed-io](#opt-services.sitespeed-io.enable).
 
+<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - The latest version of `clonehero` now stores custom content in `~/.clonehero`. See the [migration instructions](https://clonehero.net/2022/11/29/v23-to-v1-migration-instructions.html). Typically, these content files would exist along side the binary, but the previous build used a wrapper script that would store them in `~/.config/unity3d/srylain Inc_/Clone Hero`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 83b2a45dbd3b..2bd1e6cbdc5b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -887,6 +887,7 @@
   ./services/networking/harmonia.nix
   ./services/networking/haproxy.nix
   ./services/networking/headscale.nix
+  ./services/networking/hetzner-api-dyndns.nix
   ./services/networking/hostapd.nix
   ./services/networking/htpdate.nix
   ./services/networking/https-dns-proxy.nix
diff --git a/nixos/modules/services/networking/hetzner-api-dyndns.nix b/nixos/modules/services/networking/hetzner-api-dyndns.nix
new file mode 100644
index 000000000000..1aad76fc092e
--- /dev/null
+++ b/nixos/modules/services/networking/hetzner-api-dyndns.nix
@@ -0,0 +1,89 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.hetzner-api-dyndns;
+  ifNotNull = opt: val: lib.optionalString (val != null) "-${opt} ${escapeShellArg val}";
+  baseCmd = "hetzner-dyndns ${ifNotNull "Z" cfg.zoneName} ${ifNotNull "z" cfg.zoneId} -n ${escapeShellArg cfg.recordName}  -t ${toString cfg.ttl}";
+in {
+  meta.maintainers = with lib.maintainers; [ e1mo ];
+
+  options.services.hetzner-api-dyndns = {
+    enable = mkEnableOption (lib.mdDoc "dynamic DNS record updating via the Hetzner DNS API.");
+    recordName = mkOption {
+      type = types.str;
+      example = "dyn";
+      description = lib.mdDoc ''
+        The name of the record to update.
+        Use `@` to update the root record for the zone itself.
+      '';
+    };
+    recordTypes = mkOption {
+      type = types.nonEmptyListOf (types.enum [ "AAAA" "A" ]);
+      default = [ "AAAA" "A" ];
+      example = [ "A" ];
+      description = lib.mdDoc "The record type(s) to update automatically (A for IPv4, AAAA for IPv6).";
+    };
+    zoneName = mkOption {
+      type = with types; nullOr str;
+      default = null;
+      example = "my-zone.net";
+      description = lib.mdDoc ''
+        The zone name for which to update the selected record(s).
+        Mutually exclusive with {option}`services.hetzner-api-dyndns.zoneId`.
+      '';
+    };
+    zoneId = mkOption {
+      type = with types; nullOr str;
+      default = null;
+      example = "DaGaoE6YzDTQHKxrtzfkTx";
+      description = lib.mdDoc ''
+        The zone ID (Hetzner specific).
+        Mutually exclusive with {option}`services.hetzner-api-dyndns.zoneName`.
+      '';
+    };
+    environmentFile = mkOption {
+      type = types.path;
+      description = lib.mdDoc ''
+        Environment file containing the {env}`HETZNER_AUTH_API_TOKEN` variable.
+        See <https://github.com/FarrowStrange/hetzner-api-dyndns> for other available options.
+      '';
+    };
+    ttl = mkOption {
+      type = types.ints.positive;
+      default = 60;
+      example = 120;
+      description = lib.mdDoc "TTL of the record(s), in seconds.";
+    };
+    startAt =  mkOption {
+      type = types.str;
+      default = "*:0/5";
+      example = "hourly";
+      description = lib.mdDoc ''
+        When (aka. how often) to run the script. Default is every five minutes.
+        Must be in the format described in {manpage}`systemd.time(7)`.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [{
+      assertion = with cfg; (zoneName != zoneId) && (zoneName == null || zoneId == null);
+      message = "Exactly one of `services.hetzner-api-dyndns.zoneName' and `services.hetzner-api-dyndns.zoneId' must be set.";
+    }];
+
+    systemd.services."hetzner-api-dyndns" = {
+      inherit (cfg) startAt;
+      path = [ pkgs.hetzner-api-dyndns ];
+      script = concatMapStringsSep "\n" (
+        rt: "${baseCmd} -T ${rt}"
+      ) cfg.recordTypes;
+      requires = [ "network-online.target" ];
+      serviceConfig = {
+        EnvironmentFile = cfg.environmentFile;
+        DynamicUser = true;
+      };
+    };
+  };
+}
