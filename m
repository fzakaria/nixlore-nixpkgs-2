From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Fri, 17 Mar 2023 08:53:29 +0000
Message-ID: <221535.c1473433239@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1473433239
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please check `zcat /proc/config.gz |grep -i amdgpu`

```
[nix-shell:~]$ zcat /proc/config.gz |grep -i amdgpu
CONFIG_DRM_AMDGPU=m
CONFIG_DRM_AMDGPU_SI=y
CONFIG_DRM_AMDGPU_CIK=y
CONFIG_DRM_AMDGPU_USERPTR=y
```

> its better off to use `boot.initrd.kernelModules=["amdgpu"];` to force-load from initramfs

My mistake, that was a copy-pasta. I am in fact using `boot.initrd.kernelModules=["amdgpu"];`.

> Please check with lspci -k | grep -A 3 -E "(VGA|3D)" whether the card is using the driver

```
[nix-shell:~]$ lspci -k | grep -A 3 -E "(VGA|3D)"
2f:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Navi 10 [Radeon RX 5600 OEM/5600 XT / 5700/5700 XT] (rev c1)
	Subsystem: Sapphire Technology Limited Sapphire Technology Limited Navi 10 [Radeon RX 5600 OEM/5600 XT / 5700/5700 XT]
	Kernel driver in use: amdgpu
	Kernel modules: amdgpu
```
> I think in your case lack of second line leads to radeonsi_drv_video.so not present in /run/opengl-driver/lib/dri/

I have checked that the file is at least present, but not sure how I'd go about verifying whether it was built with `libvdpau-va-gl`. I have included the `libvdpau-va-gl` package in my opengl conf at least.

```
[nix-shell:~]$ ls -la /run/opengl-driver/lib/dri/radeonsi_drv_video.so
lrwxrwxrwx 2 root root 93 Jan  1  1970 /run/opengl-driver/lib/dri/radeonsi_drv_video.so -> /nix/store/j5j4r8waw956z2xslbngiyx20kzcn6lj-mesa-22.3.5-drivers/lib/dri/radeonsi_drv_video.so
```

I'm also running sway, so I don't have any `services.xserver.*` options enabled. I'm starting `sway` with `tuigreet` (see [here](https://github.com/jnsgruk/nixos-config/blob/main/hosts/common/optional/greetd.nix))

Thanks for the quick response!
