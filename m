From: "Jan Kaifer" <jan@kaifer.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sat, 01 Oct 2022 14:20:29 +0000
Message-ID: <193912.patch.3c8e046627b8@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912/commits/3c8e046627b87ea66c955710a4ec33cdefc5728b
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version didn't change because that ir tied to Wally, but Oryx flashing and train mode chakged akd require different udev rules.
---
 .../linux/zsa-udev-rules/50-zsa.rules         | 30 +++++++++++++++++++
 .../linux/zsa-udev-rules/default.nix          | 10 ++-----
 2 files changed, 32 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/os-specific/linux/zsa-udev-rules/50-zsa.rules

diff --git a/pkgs/os-specific/linux/zsa-udev-rules/50-zsa.rules b/pkgs/os-specific/linux/zsa-udev-rules/50-zsa.rules
new file mode 100644
index 000000000000..18cd3fd3d0c0
--- /dev/null
+++ b/pkgs/os-specific/linux/zsa-udev-rules/50-zsa.rules
@@ -0,0 +1,30 @@
+# This file has been copied from https://github.com/zsa/wally/wiki/Linux-install#2-create-a-udev-rule-file
+
+# Changes applied:
+# - We need to modify the MODE in all rules from 0664 to 0666 because apps on nixos are not running under logged in user (explanation I got from ZSA devs).
+
+
+# Rules for Oryx web flashing and live training
+KERNEL=="hidraw*", ATTRS{idVendor}=="16c0", MODE="0666", GROUP="plugdev"
+KERNEL=="hidraw*", ATTRS{idVendor}=="3297", MODE="0666", GROUP="plugdev"
+
+# Legacy rules for live training over webusb (Not needed for firmware v21+)
+  # Rule for all ZSA keyboards
+  SUBSYSTEM=="usb", ATTR{idVendor}=="3297", GROUP="plugdev"
+  # Rule for the Moonlander
+  SUBSYSTEM=="usb", ATTR{idVendor}=="3297", ATTR{idProduct}=="1969", GROUP="plugdev"
+  # Rule for the Ergodox EZ
+  SUBSYSTEM=="usb", ATTR{idVendor}=="feed", ATTR{idProduct}=="1307", GROUP="plugdev"
+  # Rule for the Planck EZ
+  SUBSYSTEM=="usb", ATTR{idVendor}=="feed", ATTR{idProduct}=="6060", GROUP="plugdev"
+
+# Wally Flashing rules for the Ergodox EZ
+ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
+ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", MODE:="0666"
+KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", MODE:="0666"
+
+# Wally Flashing rules for the Moonlander and Planck EZ
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", \
+    MODE:="0666", \
+    SYMLINK+="stm32_dfu"
diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
index 3dfc2354fae3..42eff2adbf10 100644
--- a/pkgs/os-specific/linux/zsa-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
@@ -4,12 +4,7 @@ stdenv.mkDerivation rec {
   pname = "zsa-udev-rules";
   version = "2.1.3";
 
-  src = fetchFromGitHub {
-    owner = "zsa";
-    repo = "wally";
-    rev = "${version}-linux";
-    sha256 = "mZzXKFKlO/jAitnqzfvmIHp46A+R3xt2gOhVC3qN6gM=";
-  };
+  src = ./.;
 
   # Only copies udevs rules
   dontConfigure = true;
@@ -18,8 +13,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/lib/udev/rules.d
-    cp dist/linux64/50-oryx.rules $out/lib/udev/rules.d/
-    cp dist/linux64/50-wally.rules $out/lib/udev/rules.d/
+    cp 50-zsa.rules $out/lib/udev/rules.d/
   '';
 
   meta = with lib; {
