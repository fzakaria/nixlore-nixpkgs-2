From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/system/boot/firmware/uefi-compatibility: init
Date: Sat, 22 Jul 2023 23:39:38 +0000
Message-ID: <244933.patch.34cf2350961a@nixpkgs.nixlore.dev>
In-Reply-To: <244933@nixpkgs.nixlore.dev>
References: <244933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244933/commits/34cf2350961af11df954f49769b0484763e79019
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an UEFI compatibility layer and the first example of "firmware platform" control in nixpkgs.

Here, this U-Boot will act as firmware to boot UEFI bootloaders.
In practice, it will be used implicitly by nixos/system/boot/loader/bootloaders.nix to install
U-Boot as a bootloader.
---
 .../boot/firmware/uefi-compatibility.md       |  5 +++
 .../boot/firmware/uefi-compatibility.nix      | 40 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/modules/system/boot/firmware/uefi-compatibility.md
 create mode 100644 nixos/modules/system/boot/firmware/uefi-compatibility.nix

diff --git a/nixos/modules/system/boot/firmware/uefi-compatibility.md b/nixos/modules/system/boot/firmware/uefi-compatibility.md
new file mode 100644
index 000000000000..3fb6f5040b92
--- /dev/null
+++ b/nixos/modules/system/boot/firmware/uefi-compatibility.md
@@ -0,0 +1,5 @@
+# UEFI compatibility layer {#sec-uefi-compatibility-layer}
+
+This is the implementation of RFC 153 "Non-legacy boot NixOS", it provides
+an optional UEFI compatibility layer based on U-Boot to make
+the current system works like it is on an UEFI-enabled system.
diff --git a/nixos/modules/system/boot/firmware/uefi-compatibility.nix b/nixos/modules/system/boot/firmware/uefi-compatibility.nix
new file mode 100644
index 000000000000..b4c1564271de
--- /dev/null
+++ b/nixos/modules/system/boot/firmware/uefi-compatibility.nix
@@ -0,0 +1,40 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  supportedArchitecture =
+    let platform = config.nixpkgs.stdenv.hostPlatform;
+    in platform == "x86_64-linux" || platform == "i686-linux";
+  suggestedUBoot = {
+    "x86_64-linux" = pkgs.ubootQemuX86;
+    "i686-linux" = pkgs.ubootQemuX86;
+  }.${config.nixpkgs.stdenv.hostPlatform};
+in
+{
+  meta = {
+    maintainers = with maintainers; [ raitobezarius ];
+    doc = ./uefi-compatibility.md;
+  };
+
+  options = {
+    boot.firmware.uefi-compatibility = {
+      enable = mkEnableOption "the UEFI compatibility layer shim with U-Boot";
+      package = mkOption {
+        type = types.package;
+        defaultText = "if x86_64 or i686 then ubootQemuX86 else nothing";
+        exampleText = "pkgs.ubootPine64";
+        description = lib.mdDoc ''
+          Provide an U-Boot package as a compatibility layer,
+          by default, it aims to choose one based on your architecture,
+          if it cannot make a sensible choice based on your
+          architecture, you will need to provide it yourself.
+        '';
+      } // lib.optional supportedArchitecture { default = suggestedUBoot; };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+  };
+}
