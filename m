From: "rschatz" <rschatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 19 Jan 2026 10:34:09 +0000
Message-ID: <225743.c3767615698@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3767615698
X-GitHub-Login: rschatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the webcam working now on my Precision 5680 with libcamera v0.5.2, but *not* with libcamera v0.6.0. A little bit unfortunate for me I guess, since v0.6.0 is about to be backported ;)

The key to getting it working seems to have been to *not* use the NixOS module. Specifically, `v4l2-relayd` breaks things on my system. I'm manually replicating everything the NixOS module does, except the `v4l2-relayd` stuff.

This is my config:
```
    hardware.firmware = with pkgs; [
      ipu6-camera-bins
      ivsc-firmware
    ];
    services.udev.extraRules = ''
      SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
    '';
    boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];
    boot.kernelPackages = pkgs.linuxPackages_6_18;
```

This is on NixOS 25.11, with libcamera v0.5.2. It works on qcam, firefox, chromium, and also on zoom when launched with `libcamerify zoom`.

But updating to libcamera v0.6.0 (e.g. using qcam from nixos-unstable), I get green tint and flickering.

That feels like it's some kind of problem with autoexposure. I can actually "fix" it by fiddling around with the image. I have a very bright spot in my background. If I hold my hand in the image to cover that spot, both the flickering and also the green tint gets better and after around 30 seconds it stops completely.
