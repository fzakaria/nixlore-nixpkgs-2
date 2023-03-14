From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font reset to default font at end of boot
Date: Tue, 14 Mar 2023 18:56:10 +0000
Message-ID: <219239.c1468657269@nixpkgs.nixlore.dev>
In-Reply-To: <219239@nixpkgs.nixlore.dev>
References: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239#issuecomment-1468657269
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kindrowboat You need to request your videocard driver to be force-loaded, just like @lilyinstarlight  mentioned. 
If driver is packed into initramfs ("m") during kernel build, it stays domant, until something requests it. 
If its built in kernel, it usually automatically loads - but there is still no warrantly  (initcall_blacklist=acpi_cpufreq_init blacklisting, because acpi_cpufreq being preferred over amd_pstate, for example). 

Either way, when Xorg/Wayland start, - if they detect the "better" driver, that causes its activation in kernel, that clears the videoram, which contains font changes.

To solve this problem you need at least first line to activate the driver during early kernel start:
```
boot.initrd.kernelModules=["i915"];
services.xserver.videoDrivers=["intel"];
```
Thus when Xorg/Wayland start, there will be no need to reload the video driver and font change stays.

Xorg can sometimes have [more than one driver for same card ](https://wiki.archlinux.org/title/xorg)(AMD{amdgpu,ati}, Nvidia {nv, nouveau}), but for intel there is only one - so in your case second line (xserver.videoDrivers) is not really needed.

I realise that you have marked this case as completed, but perhaps, this could be useful for somebody in the future.
