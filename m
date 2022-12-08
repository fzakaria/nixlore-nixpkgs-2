From: "Sergei Lukianov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-smartctl-exporter: use rawio group
Date: Thu, 08 Dec 2022 18:57:24 +0000
Message-ID: <205165.patch.f7d9f11c74ce@nixpkgs.nixlore.dev>
In-Reply-To: <205165@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165/commits/f7d9f11c74cea21bf7aceb7f5208a1816de03e31
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/exporters.nix | 7 +++----
 .../services/monitoring/prometheus/exporters/smartctl.nix  | 2 +-
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 518b25d06da2..148cb31c9d41 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -184,15 +184,14 @@ let
         isSystemUser = true;
         inherit (conf) group;
       });
-      users.groups = (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {
-        "${name}-exporter" = {};
-      });
+      users.groups."${name}-exporter" = (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {});
       networking.firewall.extraCommands = mkIf conf.openFirewall (concatStrings [
         "ip46tables -A nixos-fw ${conf.firewallFilter} "
         "-m comment --comment ${name}-exporter -j nixos-fw-accept"
       ]);
+      users.groups.rawio = (mkIf ("${name}" == "smartctl") {});
       services.udev.extraRules = mkIf ("${name}" == "smartctl") ''
-        SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", GROUP="disk"
+        SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", GROUP="rawio"
       '';
       systemd.services."prometheus-${name}-exporter" = mkMerge ([{
         wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
index 50e1321a1e9c..ab826823e943 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
@@ -57,7 +57,7 @@ in {
       PrivateDevices = lib.mkForce false;
       ProtectProc = "invisible";
       ProcSubset = "pid";
-      SupplementaryGroups = [ "disk" ];
+      SupplementaryGroups = [ "disk" "rawio" ];
       SystemCallFilter = [ "@system-service" "~@privileged" ];
     };
   };
