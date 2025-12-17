From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 17 Dec 2025 04:53:40 +0000
Message-ID: <225743.c3663641082@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3663641082
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's too bad, I was really hoping this would work for you. I noticed you're on 25.11 instead of my unstable, but I don't think that should matter because I don't see any changes to the relevant ipu6 packages since branchoff.

Are you both using pipewire? I have `services.pipewire.enable = true` in my config, and I think that's how desktop apps access libcamera devices.

Besides that, rather than using the `ipu6` nixos module, I am manually doing the ipu6 driver enablement like this:

```nix
hardware.firmware = with pkgs; [
  ipu6-camera-bins
  ivsc-firmware
];  
services.udev.extraRules = ''
  SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
'';
boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];
```

I wouldn't expect that to matter; the only difference vs. the ipu6 module is that I'm intentionally not enabling the `v4l2-relayd` service, but I suppose this is also something you could try out.
