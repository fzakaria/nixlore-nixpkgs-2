From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Tue, 08 Jun 2021 08:10:58 +0000
Message-ID: <120602.c856557302@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-856557302
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the legacy 340 driver is [marked as not supporting GLVND](https://github.com/NixOS/nixpkgs/blob/29e6e27d4f02b9d3ccf58900427fca793faab68f/pkgs/os-specific/linux/nvidia-x11/default.nix#L63), but that `useGLVND` flag seems to affect only the driver build script and the `primus` and `bumblebee` packages.

The `services.xserver.videoDrivers = [ "nvidiaLegacy340" ];` option is obsolete; I needed to use these options in NixOS 21.05 instead:
```
boot.kernelPackages = pkgs.linuxPackages_5_4;
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_340;
```
(Looks like the legacy 340 driver does not compile for the Linux 5.10.y kernel which is now the default version, so I needed to revert to Linux 5.4.y).

And then I found another option which seems to fix the libGL problem:
```
hardware.opengl.setLdLibraryPath = true;
```
The description for `hardware.opengl.setLdLibraryPath` says that this option is supposed to be set by the OpenGL driver; however, the only places where this option is set are `nixos/modules/hardware/video/amdgpu-pro.nix` and `nixos/modules/virtualisation/parallels-guest.nix`. Maybe the NVIDIA driver module should also set this option when the legacy 340 version is selected?
