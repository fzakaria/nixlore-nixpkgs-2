From: "imchairmanm" <imchairmanm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 08 Nov 2023 18:02:23 +0000
Message-ID: <225743.c1802391254@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1802391254
X-GitHub-Login: imchairmanm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in to say that this is no longer working for me as of a week or two ago.

## Reporting Failure

* Device: Lenovo X1 Carbon Gen 10 21CBCTO1WW
* `uname -a`
```
Linux nixos 6.6.0 #1-NixOS SMP PREEMPT_DYNAMIC Mon Oct 30 02:31:08 UTC 2023 x86_64 GNU/Linux
```
* `nixos-version`
```
23.11pre544052.85f1ba3e5167 (Tapir)
```
* `lsmod | grep -Ei "int3472|ipu"`
```
intel_skl_int3472_tps68470    20480  0
intel_skl_int3472_discrete    28672  0
led_class              24576  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
```
* `dmesg | grep -Ei "int3472|ipu"`
```
[    0.009332] ACPI: SSDT 0x0000000090026000 000150 (v02 LENOVO IpuSsdt  00001000 INTL 20200717)
```
* ```
   nix shell nixpkgs#acpica-tools
   sudo cat /sys/firmware/acpi/tables/DSDT > dsdt.dat
   iasl -tc dsdt.dat
   grep -A4 '(CAM' dsdt.dsl # output of this please
   ```
```
        Device (CAM0)
        {
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
--
        Device (CAM1)
        {
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
```
