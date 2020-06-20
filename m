From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] common/cpu/intel: add vaapi/vdpau drivers
Date: Sat, 20 Jun 2020 11:11:03 +0000
Message-ID: <91160.patch.b1304963c8c2@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/b1304963c8c296ee20918a3604f2d92227b1a868
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this to work on MacBookAir4,1 and I'm going to deploy it
to MacBookAir6,2 today and Lenovo ThinkPad X230 in a week from now.
Also, cleaned up Lenovo ThinkPad X230 profile.
---
 common/cpu/intel/default.nix     | 10 +++++++++-
 lenovo/thinkpad/x230/default.nix | 14 ++++----------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/common/cpu/intel/default.nix b/common/cpu/intel/default.nix
index e3ce9193050e..84997f18f02f 100644
--- a/common/cpu/intel/default.nix
+++ b/common/cpu/intel/default.nix
@@ -1,4 +1,12 @@
+{ lib, pkgs, ... }:
+
 {
-  hardware.cpu.intel.updateMicrocode = true;
+  hardware.cpu.intel.updateMicrocode = lib.mkDefault true;
   services.xserver.videoDrivers = [ "intel" ];
+
+  hardware.opengl.extraPackages = with pkgs; [
+    vaapiIntel
+    vaapiVdpau
+    libvdpau-va-gl
+  ];
 }
diff --git a/lenovo/thinkpad/x230/default.nix b/lenovo/thinkpad/x230/default.nix
index daeda9e75607..913b526cd012 100644
--- a/lenovo/thinkpad/x230/default.nix
+++ b/lenovo/thinkpad/x230/default.nix
@@ -1,24 +1,18 @@
 { config, lib, pkgs, ... }:
 
-with lib; {
+{
   imports = [
     ../.
     ../../../common/cpu/intel
   ];
 
   boot = {
+    extraModulePackages = with config.boot.kernelPackages; [
+      acpi_call
+    ];
     kernelModules = [
       "acpi_call"
       "tpm-rng"
     ];
-    extraModulePackages = with config.boot.kernelPackages; [
-      acpi_call
-    ];
   };
-
-  hardware.opengl.extraPackages = with pkgs; [
-    vaapiIntel
-    vaapiVdpau
-    libvdpau-va-gl
-  ];
 }
