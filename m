From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Fri, 17 Mar 2023 05:07:07 +0000
Message-ID: <221535.c1473137861@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1473137861
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check `zcat /proc/config.gz |grep -i amdgpu` how the driver is built. AFAIK by default its built as module (`CONFIG_DRM_AMDGPU=m`) into initramfs, so `boot.kernelModules` will have no effect (unless kernel is rebuilt with it integrated (`CONFIG_DRM_AMDGPU=y`)) and its better off to use `boot.initrd.kernelModules=["amdgpu"];` to force-load from initramfs.

Please check with `lspci -k | grep -A 3 -E "(VGA|3D)"` whether the card is using the driver. Unless Xorg/Wayland are started with a corresponding driver assigned, or amdgpu isn't force-loaded at boot, it won't be loaded - which could lead to this error. This is what is needed for Xorg to load it (as example):

```
boot.initrd.kernelModules=["amdgpu"];
services.xserver.videoDrivers=["amdgpu"];
services.xserver.enable=true;
services.xserver.displayManager.sddm.enable=true; #or any other
services.xserver.desktopManager.plasma5.enable=true; #or any other
hardware.opengl.extraPackages=with pkgs;[vaapiVdpau libvdpau-va-gl];
```

I think in your case lack of second line leads to `radeonsi_drv_video.so` not present in `/run/opengl-driver/lib/dri/`; if kernel driver is loaded at boot time or by xorg through xorg driver, then this error would imply  `radeonsi_drv_video.so` is built without support for libvdpau-va-gl.


As example, with settings above in 22.11 under Xorg I get this:
```
> nix-shell -p libva-utils --run vainfo
these 2 paths will be fetched (0.46 MiB download, 2.77 MiB unpacked):
  /nix/store/sblwiksvkz5lin4m3661498njwxk76ja-libva-utils-2.15.0
  /nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux
copying path '/nix/store/sblwiksvkz5lin4m3661498njwxk76ja-libva-utils-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux' from 'https://cache.nixos.org'...
libva info: VA-API version 1.16.0
libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
libva info: Found init function __vaDriverInit_1_16
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.16 (libva 2.15.0)
vainfo: Driver version: Mesa Gallium driver 22.2.5 for AMD Radeon RX 570 Series (polaris10, LLVM 14.0.6, DRM 3.48, 6.0.10-lqx1)
vainfo: Supported profile and entrypoints
      VAProfileMPEG2Simple            : VAEntrypointVLD
      VAProfileMPEG2Main              : VAEntrypointVLD
      VAProfileVC1Simple              : VAEntrypointVLD
      VAProfileVC1Main                : VAEntrypointVLD
      VAProfileVC1Advanced            : VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointEncSlice
      VAProfileH264Main               : VAEntrypointVLD
      VAProfileH264Main               : VAEntrypointEncSlice
      VAProfileH264High               : VAEntrypointVLD
      VAProfileH264High               : VAEntrypointEncSlice
      VAProfileHEVCMain               : VAEntrypointVLD
      VAProfileHEVCMain               : VAEntrypointEncSlice
      VAProfileHEVCMain10             : VAEntrypointVLD
      VAProfileJPEGBaseline           : VAEntrypointVLD
      VAProfileNone                   : VAEntrypointVideoProc

> lspci -k | grep -A 3 -E "(VGA|3D)"
26:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Ellesmere [Radeon RX 470/480/570/570X/580/580X/590] (rev ef)
        Subsystem: Micro-Star International Co., Ltd. [MSI] Radeon RX 570 Armor 8G OC
        Kernel driver in use: amdgpu
        Kernel modules: amdgpu
```

Kernel is `boot.kernelPackages=pkgs.linuxPackages_lqx;`  
```
> uname --all 
Linux net 6.0.10-lqx1 #1-NixOS ZEN SMP PREEMPT_DYNAMIC
```
