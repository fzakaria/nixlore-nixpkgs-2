From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Add hardening options for single units
Date: Thu, 05 Oct 2023 16:40:15 +0000
Message-ID: <259217.patch.a881059b8c3c@nixpkgs.nixlore.dev>
In-Reply-To: <259217@nixpkgs.nixlore.dev>
References: <259217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259217/commits/a881059b8c3c8cd918f83670785cc2c2e7b6c142
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/system/boot/systemd/hardening.nix | 80 +++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 nixos/modules/system/boot/systemd/hardening.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4e2275cc661d..4b7dd723758b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1416,6 +1416,7 @@
   ./system/boot/stage-2.nix
   ./system/boot/systemd.nix
   ./system/boot/systemd/coredump.nix
+  ./system/boot/systemd/hardening.nix
   ./system/boot/systemd/initrd-secrets.nix
   ./system/boot/systemd/initrd.nix
   ./system/boot/systemd/journald.nix
diff --git a/nixos/modules/system/boot/systemd/hardening.nix b/nixos/modules/system/boot/systemd/hardening.nix
new file mode 100644
index 000000000000..9da2fe78fea6
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/hardening.nix
@@ -0,0 +1,80 @@
+{ config, lib, ... }:
+let
+  toplevelConfig = config;
+  # mkDefault is 1000
+  # assignment is 100
+  # This ensures that service defaults are overwritten, while
+  # giving the administrator a chance to just override by assigning.
+  mkDefaulter = lib.mkOverride 999;
+in {
+  options = {
+    systemd.services = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule ({ name, config, ... }: {
+        options.hardening = lib.mkOption {
+          description = ''
+            Version of systemd hardening for this particular unit.
+            When new hardening options are introduced, a new version is added here
+            so old services don't break. This means that new services that are added
+            should always use the highest available version while existing services
+            should be upgraded (and tested) service by service when a new version
+            is introduced.
+
+            - 0 is no confinement at all.
+            - 1 is the current state of confinement. Requires systemd >= 245.
+          '';
+          default = 0;
+          type = lib.types.enum [ 0 1 ];
+        };
+
+        config = lib.mkMerge [
+          (lib.mkIf (config.hardening >= 2) {
+            serviceConfig = lib.mapAttrs (_: mkDefaulter) {
+              # Filesystem stuff
+              ProtectSystem = "strict"; # Prevent writing to most of /
+              ProtectHome = true; # Prevent accessing /home and /root
+              PrivateTmp = true; # Give an own directory under /tmp
+              PrivateDevices = true; # Deny access to most of /dev
+              ProtectKernelTunables = true; # Protect some parts of /sys
+              ProtectControlGroups = true; # Remount cgroups read-only
+              RestrictSUIDSGID = true; # Prevent creating SETUID/SETGID files
+              PrivateMounts = true; # Give an own mount namespace
+              RemoveIPC = true;
+              UMask = "0077";
+
+              # Capabilities
+              CapabilityBoundingSet = ""; # Allow no capabilities at all
+              NoNewPrivileges = true; # Disallow getting more capabilities. This is also implied by other options.
+
+              # Kernel stuff
+              ProtectKernelModules = true; # Prevent loading of kernel modules
+              SystemCallArchitectures = "native"; # Usually no need to disable this
+              ProtectKernelLogs = true; # Prevent access to kernel logs
+              ProtectClock = true; # Prevent setting the RTC
+
+              # Networking
+              RestrictAddressFamilies = ""; # Example: "AF_UNIX AF_INET AF_INET6"
+              PrivateNetwork = true; # Isolate the entire network
+
+              # Misc
+              LockPersonality = true; # Prevent change of the personality
+              ProtectHostname = true; # Give an own UTS namespace
+              RestrictRealtime = true; # Prevent switching to RT scheduling
+              MemoryDenyWriteExecute = true; # Maybe disable this for interpreters like python
+              PrivateUsers = true; # If anything randomly breaks, it's mostly because of this
+              RestrictNamespaces = true;
+            };
+          })
+        ];
+      }));
+    };
+  };
+
+  config.warnings = []
+    ++ lib.mapAttrsToList (k: _: "${k}.service is running as implicit root, this should not be done in production.")
+      (lib.filterAttrs (_: v: v.hardening != 0 && !(v.serviceConfig ? User) && ((v.serviceConfig ? DynamicUser) -> v.serviceConfig.DynamicUser))
+        toplevelConfig.systemd.services)
+    ++ lib.mapAttrsToList (k: _: "${k}.service has no system call filter.")
+      (lib.filterAttrs (_: v: v.hardening != 0 && !(v.serviceConfig ? SystemCallFilter))
+        toplevelConfig.systemd.services)
+  ;
+}
