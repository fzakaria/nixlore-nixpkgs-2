From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Sun, 02 Apr 2023 18:32:42 +0000
Message-ID: <212799.c1493410260@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1493410260
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just playing around with this again, trying with the following configuration:
```nix
{ config, pkgs, lib, ... }:
{
  boot.extraModulePackages = with config.boot.kernelPackages; [
    ipu6-drivers
  ];

  hardware.firmware = with pkgs; [
    ipu6ep-camera-bin
  ];

  environment.systemPackages = with pkgs; [
    gst_all_1.gstreamer
    gst_all_1.icamerasrc
    ipu6ep-camera-bin
  ];
}
```

Now I'm trying get something out of `icamerasrc` as documented [here](https://github.com/intel/icamerasrc/tree/icamerasrc_slim_api#pipeline-examples).

Thus I'm running `sudo -E gst-launch-1.0 icamerasrc device-name=tpg_ipu6 ! video/x-raw,format=YUY2,width=1280,height=720 ! videoconvert ! ximagesink`

but sadly this just leads to:
```
(gst-plugin-scanner:240643): GStreamer-WARNING **: 20:46:41.716: Failed to load plugin '/run/current-system/sw/lib/gstreamer-1.0/libgsticamerasrc.so': libia_bcomp.so: cannot open shared object file: No such file or directory
ERROR: pipeline could not be constructed: no element "icamerasrc".
```

I noticed that all those `Failed to load plugin` errors are only shown the first time the command is being run.
I have to remove the gstreamer-cache for them to be shown again (eg. `sudo rm -rf ~/.cache/gstreamer-1.0/`)

FYI i updated the packages to the most recent engineering-release: https://github.com/NixOS/nixpkgs/compare/master...betaboon:nixpkgs:wip-ipu6
