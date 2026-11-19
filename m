From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/zfs: add exportOnShutdown option
Date: Thu, 19 Nov 2026 04:46:06 +0000
Message-ID: <590221.patch.ad52766345d7@nixpkgs.nixlore.dev>
In-Reply-To: <590221@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221/commits/ad52766345d7c0e3fb6b664f8eac9787a421ca1c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (Deepseek V4.1 Flash 1017)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/tasks/filesystems/zfs.nix       | 27 ++++++++--
 nixos/tests/zfs.nix                           | 50 +++++++++++++++++++
 3 files changed, 75 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..60818ee03072 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -48,6 +48,8 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
+- `boot.zfs` gained a [`exportOnShutdown`](#opt-boot.zfs.exportOnShutdown) option to export all imported pools on shutdown. It defaults to `false`.
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index f2ecde738499..a11e0a3fe29d 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -370,6 +370,9 @@ in
 
           Thus it is recommended to keep this option disabled, keeping the protection.
 
+          If you regularly need to to force import, consider setting
+          {option}`boot.zfs.exportOnShutdown` instead.
+
           If NixOS fails to boot because the root pool cannot be imported
           (with this option disabled), you should boot
           with the `zfs_force=1` option as a kernel parameter (e.g. by manually
@@ -393,6 +396,16 @@ in
         '';
       };
 
+      exportOnShutdown = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to export all imported ZFS pools on shutdown.
+
+          See {manpage}`zpool-export(1)` for details.
+        '';
+      };
+
       requestEncryptionCredentials = lib.mkOption {
         type = lib.types.either lib.types.bool (lib.types.listOf lib.types.str);
         default = true;
@@ -766,10 +779,16 @@ in
       };
 
       systemd.shutdownRamfs.contents."/etc/systemd/system-shutdown/zpool".source =
-        pkgs.writeShellScript "zpool-sync-shutdown" ''
-          exec ${cfgZfs.package}/bin/zpool sync
-        '';
-      systemd.shutdownRamfs.storePaths = [ "${cfgZfs.package}/bin/zpool" ];
+        pkgs.writeShellScript "zpool-sync-shutdown"
+          (
+            ''
+              ${lib.getExe' cfgZfs.package "zpool"} sync
+            ''
+            + lib.optionalString cfgZfs.exportOnShutdown ''
+              ${lib.getExe' cfgZfs.package "zpool"} export -a
+            ''
+          );
+      systemd.shutdownRamfs.storePaths = [ (lib.getExe' cfgZfs.package "zpool") ];
 
       # TODO FIXME See https://github.com/NixOS/nixpkgs/pull/99386#issuecomment-798813567. To not break people's bootloader and as probably not everybody would read release notes that thoroughly add inSystem.
       boot.loader.grub = lib.mkIf (inInitrd || inSystem) {
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 9b4f4b8cbdc6..0c6e83c31fd7 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -293,6 +293,56 @@ in
       '';
   };
 
+  export-on-shutdown = runTest {
+    name = "zfs-export-on-shutdown";
+    nodes.machine =
+      { lib, ... }:
+      {
+        virtualisation = {
+          emptyDiskImages = [ 4096 ];
+          useBootLoader = true;
+          useEFIBoot = true;
+        };
+        boot.loader.systemd-boot.enable = true;
+        boot.loader.timeout = 0;
+        boot.loader.efi.canTouchEfiVariables = true;
+        networking.hostId = "deadbeef";
+        boot.supportedFilesystems = [ "zfs" ];
+        boot.zfs.devNodes = "/dev/disk/by-uuid";
+        boot.zfs.forceImportRoot = false;
+        boot.zfs.exportOnShutdown = true;
+
+        specialisation.otherHost.configuration = {
+          networking.hostId = lib.mkForce "deadcafe";
+        };
+      };
+
+    testScript =
+      { nodes, ... }:
+      let
+        otherHost = nodes.machine.specialisation.otherHost.configuration.system.build.toplevel;
+      in
+      ''
+        machine.wait_for_unit("multi-user.target")
+
+        with subtest("pools are exported on shutdown"):
+            machine.succeed(
+                "zpool create tank /dev/vdb",
+                "zfs create tank/data",
+                "zpool list tank",
+                "${otherHost}/bin/switch-to-configuration boot",
+            )
+            machine.shutdown()
+            machine.start()
+            machine.wait_for_unit("multi-user.target")
+            assert "deadcafe" in machine.succeed("hostid")
+            machine.succeed(
+                "zpool import tank",
+                "zpool list tank",
+            )
+      '';
+  };
+
   zfs-mount-generator = runTest {
     name = "zfs-mount-generator";
     nodes.machine =
