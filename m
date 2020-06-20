From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] Add Purism Librem 13v3 profile
Date: Sat, 20 Jun 2020 11:11:31 +0000
Message-ID: <91160.patch.5a545d71456d@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/5a545d71456da6ff1f04e77860a0ee934604f464
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.org                     |  1 +
 purism/librem/13v3/README.md   | 12 ++++++++++++
 purism/librem/13v3/default.nix | 13 +++++++++++++
 3 files changed, 26 insertions(+)
 create mode 100644 purism/librem/13v3/README.md
 create mode 100644 purism/librem/13v3/default.nix

diff --git a/README.org b/README.org
index 358daaaa9bb7..a6b1faade3d7 100644
--- a/README.org
+++ b/README.org
@@ -37,6 +37,7 @@ should look like:
 | [[file:microsoft/surface-pro/3][Microsoft Surface Pro 3]]   | ~<nixos-hardware/microsoft/surface-pro/3>~ |
 | [[file:raspberry-pi/2][Raspberry Pi 2]]            | ~<nixos-hardware/raspberry-pi/2>~          |
 | [[file:samsung/np900x3c][Samsung Series 9 NP900X3C]] | ~<nixos-hardware/samsung/np900x3c>~        |
+| [[file:purism/librem/13v3][Purism Librem 13v3]] | ~<nixos-hardware/purism/librem/13v3>~ |
 | Supermicro A1SRi-2758F    | ~<nixos-hardware/supermicro/a1sri-2758f>~  |
 | Supermicro X10SLL-F       | ~<nixos-hardware/supermicro/x10sll-f>~     |
 |---------------------------+--------------------------------------------|
diff --git a/purism/librem/13v3/README.md b/purism/librem/13v3/README.md
new file mode 100644
index 000000000000..8009eb3279c4
--- /dev/null
+++ b/purism/librem/13v3/README.md
@@ -0,0 +1,12 @@
+Librem comes with Coreboot + SeaBIOS payload. That means EFI boot is not
+possible. Use `fdisk` to partition hard drive, and GRUB as a bootloader:
+
+```nix
+{
+  boot.loader.grub = {
+    enable = true;
+    device = "/dev/sda";
+    version = 2;
+  };
+}
+```
diff --git a/purism/librem/13v3/default.nix b/purism/librem/13v3/default.nix
new file mode 100644
index 000000000000..89ae07e4e693
--- /dev/null
+++ b/purism/librem/13v3/default.nix
@@ -0,0 +1,13 @@
+{
+  imports = [
+    ../../../common/cpu/intel
+    ../../../common/pc/laptop
+  ];
+
+  # https://github.com/systemd/systemd/pull/9318
+  services.udev.extraHwdb = ''
+    # Purism Librem 13 V3
+    evdev:atkbd:dmi:bvn*:bvr*:bd*:svnPurism*:pn*Librem13v3*:pvr*
+     KEYBOARD_KEY_56=backslash
+  '';
+}
