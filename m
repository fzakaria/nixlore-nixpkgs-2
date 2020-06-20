From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] add lenovo x250 (#38)
Date: Sat, 20 Jun 2020 11:10:44 +0000
Message-ID: <91160.patch.a2c6590c3d07@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/a2c6590c3d07aaeda835bf2e23964a4f116e9407
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically a meta profile that combines thinkpad + intel.
---
 README.org                       |  1 +
 lenovo/thinkpad/x250/default.nix | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 lenovo/thinkpad/x250/default.nix

diff --git a/README.org b/README.org
index f08f03228fa5..b812182e8502 100644
--- a/README.org
+++ b/README.org
@@ -30,6 +30,7 @@ should look like:
 | Lenovo ThinkPad T460s     | ~<nixos-hardware/lenovo/thinkpad/t460s>~   |
 | Lenovo ThinkPad X140e     | ~<nixos-hardware/lenovo/thinkpad/x140e>~   |
 | Lenovo ThinkPad X220      | ~<nixos-hardware/lenovo/thinkpad/x220>~    |
+| Lenovo ThinkPad X250      | ~<nixos-hardware/lenovo/thinkpad/x250>~    |
 | Microsoft Surface Pro 3   | ~<nixos-hardware/microsoft/surface-pro/3>~ |
 | Raspberry Pi 2            | ~<nixos-hardware/raspberry-pi/2>~          |
 | Samsung Series 9 NP900X3C | ~<nixos-hardware/samsung/np900x3c>~        |
diff --git a/lenovo/thinkpad/x250/default.nix b/lenovo/thinkpad/x250/default.nix
new file mode 100644
index 000000000000..36a1a8e6036c
--- /dev/null
+++ b/lenovo/thinkpad/x250/default.nix
@@ -0,0 +1,15 @@
+{ config, lib, pkgs, ... }:
+
+{
+  imports = [
+    ../.
+    ../../../common/cpu/intel
+  ];
+
+  # Thinkfan is enabled by thinkpad profile.
+  # However it requires to set a different `sensor` for this hardware, since there is no /proc/acpi/ibm/thermal
+  # Regulation also works fine without thinkfan daemon though.
+  services.thinkfan.enable = lib.mkOverride 900 false;
+
+  # maintainers: Mic92
+}
