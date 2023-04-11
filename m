From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oomd: monitor the system slice by default
Date: Tue, 11 Apr 2023 13:56:45 +0000
Message-ID: <225747.patch.8b47480774e8@nixpkgs.nixlore.dev>
In-Reply-To: <225747@nixpkgs.nixlore.dev>
References: <225747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225747/commits/8b47480774e82abf726a2ab27d711496846d75f4
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2305.section.md   |  2 +
 nixos/modules/system/boot/systemd/oomd.nix    | 41 ++++++++++++-------
 2 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index c5a29ed9f202..f0243abbbe55 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -557,6 +557,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `make-disk-image` handles `contents` arguments that are directories better, fixing a bug where it used to put them in a subdirectory of the intended `target`.
 
+- Following Fedora's behaviour, `systemd-oomd` now monitors the system slice by default, using the memory pressure policy. This can be reverted by setting `systemd-oomd.enableSystemSlice` to `false`, or disabling the daemon completely with `systemd-oomd.enable`. Monitoring of all user slices can also be enabled by setting `systemd-oomd.enableUserSlices` to `true`, but as `systemd-oomd` acts on a per-cgroup level, applications will need to spawn processes into separate cgroups (e.g. with `systemd-run`) or use a desktop environment (e.g. GNOME, KDE) that does this for them.
+
 ## Detailed migration information {#sec-release-23.05-migration}
 
 ### Pipewire configuration overrides {#sec-release-23.05-migration-pipewire}
diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
index fad755e278c7..3b3b63685381 100644
--- a/nixos/modules/system/boot/systemd/oomd.nix
+++ b/nixos/modules/system/boot/systemd/oomd.nix
@@ -1,16 +1,30 @@
-{ config, lib, ... }: let
+{ config, lib, utils, ... }: let
 
   cfg = config.systemd.oomd;
 
+  sliceConfig = {
+    ManagedOOMMemoryPressure = "kill";
+    ManagedOOMMemoryPressureLimit = "80%";
+  };
+
 in {
+  imports = [
+    (lib.mkRenamedOptionModule [ "systemd" "oomd" "enableUserServices" ] [ "systemd" "oomd" "enableUserSlices" ])
+  ];
+
   options.systemd.oomd = {
     enable = lib.mkEnableOption (lib.mdDoc "the `systemd-oomd` OOM killer") // { default = true; };
 
-    # Fedora enables the first and third option by default. See the 10-oomd-* files here:
-    # https://src.fedoraproject.org/rpms/systemd/tree/acb90c49c42276b06375a66c73673ac351025597
+    # Same defaults as Fedora, see the 10-oomd-* files here:
+    # https://src.fedoraproject.org/rpms/systemd/tree/1320fc300948e7c12d16ea8dd4e0fae3fd821d54
     enableRootSlice = lib.mkEnableOption (lib.mdDoc "oomd on the root slice (`-.slice`)");
-    enableSystemSlice = lib.mkEnableOption (lib.mdDoc "oomd on the system slice (`system.slice`)");
-    enableUserServices = lib.mkEnableOption (lib.mdDoc "oomd on all user services (`user@.service`)");
+    enableSystemSlice = lib.mkEnableOption (lib.mdDoc "oomd on the system slice") // { default = true; };
+    enableUserSlices = lib.mkEnableOption (lib.mdDoc ''
+      oomd on all user slices.
+
+      As `systemd-oomd` acts on a per-cgroup level, applications will need
+      to spawn processes into separate cgroups (e.g. with `systemd-run`)
+      or use a desktop environment (e.g. GNOME, KDE) that does this for them'');
 
     extraConfig = lib.mkOption {
       type = with lib.types; attrsOf (oneOf [ str int bool ]);
@@ -43,15 +57,14 @@ in {
     };
     users.groups.systemd-oom = { };
 
-    systemd.slices."-".sliceConfig = lib.mkIf cfg.enableRootSlice {
-      ManagedOOMSwap = "kill";
-    };
-    systemd.slices."system".sliceConfig = lib.mkIf cfg.enableSystemSlice {
-      ManagedOOMSwap = "kill";
-    };
-    systemd.services."user@".serviceConfig = lib.mkIf cfg.enableUserServices {
-      ManagedOOMMemoryPressure = "kill";
-      ManagedOOMMemoryPressureLimit = "50%";
+    systemd.slices."-".sliceConfig = lib.mkIf cfg.enableRootSlice sliceConfig;
+    systemd.slices."system".sliceConfig = lib.mkIf cfg.enableSystemSlice sliceConfig;
+    systemd.user.units."slice" = lib.mkIf cfg.enableUserSlices {
+      text = ''
+        [Slice]
+        ${utils.systemdUtils.lib.attrsToSection sliceConfig}
+      '';
+      overrideStrategy = "asDropin";
     };
   };
 }
