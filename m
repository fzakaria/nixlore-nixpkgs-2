From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] Give TLP more control over the battery and enable battery life saver parameters
Date: Sat, 20 Jun 2020 11:11:21 +0000
Message-ID: <91160.patch.e0a8e0107321@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/e0a8e0107321a86e307e9c01d91bd27b03d665d7
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/x1/6th-gen/QHD/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
index 55438fd7e4d4..1122d771f16b 100644
--- a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
+++ b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
@@ -1,9 +1,26 @@
 # X1 6th generation with a QHD (2560x1440px) display
+{ config,  ... }:
+
 {
   imports = [
     ../.
   ];
+  # give tlp more control over battery
+  boot = {
+    extraModulePackages = with config.boot.kernelPackages; [
+      acpi_call
+    ];
+    kernelModules = [
+      "acpi_call"
+    ];
+  };
 
+  # see https://linrunner.de/en/tlp/docs/tlp-faq.html#battery
+  services.tlp.extraConfig = ''
+START_CHARGE_THRESH_BAT0=75
+STOP_CHARGE_THRESH_BAT0=80
+'';
+  # fix font sizes in X
   services.xserver.dpi = 210;
   fonts.fontconfig.dpi = 210;
 }
