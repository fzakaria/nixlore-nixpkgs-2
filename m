From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 24 Oct 2025 13:35:52 +0000
Message-ID: <225743.c3443198658@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3443198658
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting success on X1 Carbon Gen 11

nixos-unstable @ 01f116e4df6a15f4ccdffb1bcd41096869fb385c
machine previously belonging to @flokli (thanks ❤️)
I had no success with the v4l2-relay setup (`hardware.ipu6.enable`), but libcamera + pipewire + xdg-portal seems to work like a charm, and Google Meet works in Firefox now. It does have a bluish tinge (missing colour profile?), and there is some noise in the feed when I have my hands on the keyboard.

```nix
{ config, pkgs, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_6_16;

  # Kernel drivers and firmware
  boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];
  hardware.firmware = with pkgs; [ ipu6-camera-bins ivsc-firmware ];

  # Portal for camera access
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*";
  };

  # Firefox portal support
  programs.firefox.preferences = {
    "media.webrtc.camera.allow-pipewire" = true;
    # probably superfluous
    "media.navigator.mediadatadecoder_vpx_enabled" = true;
  };

  # might be superfluous
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="8086", ATTR{idProduct}=="0b63", ATTR{power/control}="on"
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x8086", ATTR{device}=="0x465d", ATTR{power/control}="on"
    ACTION=="add", SUBSYSTEM=="i2c", DRIVERS=="ov01a10", ATTR{power/control}="on"
    ACTION=="add", SUBSYSTEM=="i2c", DRIVERS=="ov2740", ATTR{power/control}="on"
  '';
}
```

dmesg shows various errors (listing is sorted / uniq'd), but they are seemingly recoverable / don't seem to matter.
```
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Frame sync error
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Incomplete long packet detected
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame short packet discarded
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Multiple packet header errors detected
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Single packet header error corrected
intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Transfer FIFO overflow
intel_ipu6_isys.isys intel_ipu6.isys.40: stream close error: 3
intel_ipu6_isys.isys intel_ipu6.isys.40: stream stop time out
```
