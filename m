From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/installation-device: export ZFS pools on shutdown
Date: Thu, 19 Nov 2026 04:46:07 +0000
Message-ID: <590221.patch.032b0ee7846a@nixpkgs.nixlore.dev>
In-Reply-To: <590221@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221/commits/032b0ee7846a5ed9680dc098217d3094250fad18
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids the common problem that the installer's hostId and the
target installed system's hostId are usually different, meaning `zpool
import` at first boot of the installed system will fail without `-f` (or
`zfs_force=1` Kernel parameter).
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 +-
 nixos/modules/profiles/installation-device.nix    | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 60818ee03072..3d6d6dba3b14 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -48,7 +48,7 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
-- `boot.zfs` gained a [`exportOnShutdown`](#opt-boot.zfs.exportOnShutdown) option to export all imported pools on shutdown. It defaults to `false`.
+- `boot.zfs` gained a [`exportOnShutdown`](#opt-boot.zfs.exportOnShutdown) option to export all imported pools on shutdown. It defaults to `false`. It is `true` in the installer.
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 3865613da23c..35cc8e91ac8e 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -117,6 +117,10 @@ with lib;
     # remove warning about unset mail
     boot.swraid.mdadmConf = "PROGRAM ${pkgs.coreutils}/bin/true";
 
+    # Export pools so they may be re-imported (without `zpool import -f`) on a
+    # system with a different hostId (e.g. the installation target).
+    boot.zfs.exportOnShutdown = mkDefault true;
+
     # Show all debug messages from the kernel but don't log refused packets
     # because we have the firewall enabled. This makes installs from the
     # console less cumbersome if the machine has a public IP.
