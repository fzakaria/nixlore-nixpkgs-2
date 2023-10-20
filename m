From: "ChristianHardin" <ChristianHardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 20 Oct 2023 01:48:31 +0000
Message-ID: <225743.c1771947813@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1771947813
X-GitHub-Login: ChristianHardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting Failure
---
- `Dell XPS 15 (9510)`
- `uname -a`
```
Linux cauldron 6.1.58 #1-NixOS SMP PREEMPT_DYNAMIC Sun Oct 15 16:32:41 UTC 2023 x86_64 GNU/Linux
```
-  `nixos-version`
```
23.05.4407.80c1aab72515 (Stoat)
```
- `lsmod | grep -Ei "int3472|ipu"`
```
intel_skl_int3472_tps68470    20480  0
regmap_i2c             16384  1 intel_skl_int3472_tps68470
intel_skl_int3472_discrete    16384  0
i2c_core              114688  17 i2c_designware_platform,videodev,i2c_hid,i2c_designware_core,drm_kms_helper,intel_hid,i2c_algo_bit,intel_skl_int3472_tps68470,drm_display_helper,ee1004,i2c_smbus,i2c_i801,i2c_hid_acpi,i915,psmouse,regmap_i2c,drm
mfd_core               20480  5 intel_pmc_bxt,rtsx_pci,intel_skl_int3472_tps68470,hid_sensor_hub,intel_lpss
```
- `dmesg | grep -Ei "int3472|ipu"`
``` No Output ```
- ```  nix shell nixpkgs#acpica-tools
  sudo cat /sys/firmware/acpi/tables/DSDT > dsdt.dat
  iasl -tc dsdt.dat
  grep -A4 '(CAM' dsdt.dsl # output of this please```
```        Device (CAM0)
        {
            Name (_ADR, Zero)  // _ADR: Address
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_CID, "INT3471")  // _CID: Compatible ID
--
        Device (CAM1)
        {
            Name (_ADR, Zero)  // _ADR: Address
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_CID, "INT3474")  // _CID: Compatible ID```
