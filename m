From: "joshkraan" <joshkraan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 07 Jan 2026 03:59:35 +0000
Message-ID: <225743.c3717229119@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3717229119
X-GitHub-Login: joshkraan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Reporting Success on Dell Latitude 7440

 Device: Dell Latitude 7440
```
uname -a
Linux lati 6.18.3 #1-NixOS SMP PREEMPT_DYNAMIC Fri Jan  2 11:57:31 UTC 2026 x86_64 GNU/Linux
```
```
nixos-version
26.05.20260105.9f0c42f (Yarara)
```

I have had success with libcamera v0.6.0. Setting media.webrtc.camera.allow-pipewire to true in Firefox allows Google Meet and Zoom to work. Cheese also works. I no longer have a long list of "ipu6" entries when selecting a camera.

The image has a green tint to it, and strangely if I have the overhead florescent lights in view then things start to flicker at ~2 Hz. Maybe an issue with auto-exposure?

Here is the config that I am using. Note that some of these options are not needed for basic functionality (see edit).

```
{ config, pkgs, ... }:

{
  hardware.firmware = with pkgs; [
    ipu6-camera-bins
    ivsc-firmware
  ];
    
  services.udev.extraRules = ''
    SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
  '';

  boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];

  # provides libcamerify
  environment.systemPackages = with pkgs; [
    libcamera
  ];

  # https://jgrulich.cz/2024/08/19/making-pipewire-default-option-for-firefox-camera-handling/
  services.pipewire.wireplumber.extraConfig."disable-v4l2" = {
    "wireplumber.profiles" = {
      "main" = {"monitor.v4l2" = "disabled";};
    };
  };

}

```

Edit: I did some further testing and removed unnecessary configuration (adding my user to the video group is not needed). The wireplumber config is not needed for the camera to function, but it did remove the extra ipu6 entries. The Zoom desktop app could not find the camera, but it did work if I launched it with `libcamerify zoom` (the `libcamerify` command is provided by the libcamera package).
