From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Thu, 16 Feb 2023 00:47:39 +0000
Message-ID: <212799.c1432301078@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1432301078
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### How to install?

This is an idea of how to set these packages up.

```nix
{
  boot.extraModulePackages = with config.boot.kernelPackages; [
    ipu6-drivers
    ivsc-driver
  ];

  hardware.firmware = with pkgs; [
    # alder lake (12th gen)
    ipu6ep-camera-bin
    # tiger lake (11th gen)
    #ipu6-camera-bin
    ivsc-firmware
  ];

  environment.systemPackages = with pkgs; [
    # exposes the library below /run/current-system/sw/lib/gstreamer-1.0/
    gst_all_1.icamerasrc
    # expose libraries in /run/current-system/sw/lib
    # alder lake (12th gen)
    ipu6ep-camera-bin
    # tiger lake (11th gen)
    #ipu6-camera-bin
  ];
}
```
