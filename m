From: "Julien Mourer" <getkey@getkey.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos-generate-config: Enable microcode updates if enableAllFirmware is set
Date: Sun, 06 Mar 2022 14:13:10 +0000
Message-ID: <163014.patch.671788bacdf2@nixpkgs.nixlore.dev>
In-Reply-To: <163014@nixpkgs.nixlore.dev>
References: <163014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163014/commits/671788bacdf2065f91da3eb8352f6f63da56a292
X-GitHub-Login: getkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it works with enableRedistributableFirmware, which is a subset of enableAllFirmware, it should also work with enableAllFirmware.
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 57aef50a0f6b..732410b84499 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -116,8 +116,8 @@ if (-e "/sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors") {
 push @kernelModules, "kvm-intel" if hasCPUFeature "vmx";
 push @kernelModules, "kvm-amd" if hasCPUFeature "svm";
 
-push @attrs, "hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;" if cpuManufacturer "AuthenticAMD";
-push @attrs, "hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;" if cpuManufacturer "GenuineIntel";
+push @attrs, "hardware.cpu.amd.updateMicrocode = lib.mkDefault (config.hardware.enableRedistributableFirmware || config.hardware.enableAllFirmware);" if cpuManufacturer "AuthenticAMD";
+push @attrs, "hardware.cpu.intel.updateMicrocode = lib.mkDefault (config.hardware.enableRedistributableFirmware || config.hardware.enableAllFirmware);" if cpuManufacturer "GenuineIntel";
 
 
 # Look at the PCI devices and add necessary modules.  Note that most
