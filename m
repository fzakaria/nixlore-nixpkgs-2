From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop muxless nvidia card don't work with 2 displays on PRIME Offload
Date: Mon, 26 Sep 2022 13:55:23 +0000
Message-ID: <189378.c1258080462@nixpkgs.nixlore.dev>
In-Reply-To: <189378@nixpkgs.nixlore.dev>
References: <189378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189378#issuecomment-1258080462
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you (@AdsonCicilioti) experience crashes at any point experimenting with xrandr and your muxless nvidia card? I'm running on a Thinkpad X1 Extreme G4

Hi @moritzschaefer 

Exactly! If stay change video settings with `xrandr` in some times, the X crashes.

I'm suspicious, and slightly suspicious, of the way the nvidia driver is implemented in nixos. I investigated the nvidia derivation of nixpkgs, and it bothers me a lot that there is some Xorg config file in `/etc/X11/`. On Arch Linux for example, just install the nvidia driver, indicate the modules `nvidia`, `nvidia-drm`, `nvidia-modeset` and `nvidia-uvm` in a kernel module manager like `mkinitcpio`, for example . One important thing to improve fluidity is to add the `nvidia_drm.modeset=1` option to the kernel parameters. Ready! Any muxless laptop with Nvidia is able to work with external displays in prime offload (intel on primary) mode.

One thing I don't understand either, but I suspect it could also be causing a problem, is the `udev` rules that the `nvidia` branch implements.

Anyway. It must be a combination of things. We know that the proprietary closed `nvidia` driver doesn't help much, but it has improved and many old workrounds are no longer needed. I think the implementation should be simple, without Xorg confs, as I said above. A refactoring that makes the basic installation leaner and some settings optional would be interesting.
