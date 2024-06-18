From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 18 Jun 2024 15:04:14 +0000
Message-ID: <225743.c2176332873@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2176332873
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting failure
Webcam does not show up in Zoom or in Firefox.

* device: Dell Latitude 7350
* `uname -a`: `Linux nixe-work 6.9.4 #1-NixOS SMP PREEMPT_DYNAMIC Wed Jun 12 09:39:59 UTC 2024 x86_64 GNU/Linux`
* `nixos-version`: `24.11.20240613.e9ee548 (Vicuna)`
* `lsmod | grep -Ei "int3472|ipu"`: 
```
intel_skl_int3472_tps68470    20480  0
intel_skl_int3472_discrete    28672  0
led_class              20480  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```
* `dmesg | grep -Ei "int3472|ipu"`: ``
* `grep -A4 '(CAM' dsdt.dsl`:
```
        Device (CAM0)
        {
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_CID, "INT3471")  // _CID: Compatible ID
            Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
--
        Device (CAM1)
        {
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_CID, "INT3474")  // _CID: Compatible ID
            Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
```

I tried the following snippet:
```nix
hardware.ipu6 = {
  enable = true;
  platform = "ipu6epmtl";
};
```

But then the build of `ipu6-drivers-unstable-2023-11-24.drv` fails. Here is the log: [build-error.log](https://github.com/user-attachments/files/15888486/build-error.log)
