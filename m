From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Wed, 03 Jan 2024 15:40:03 +0000
Message-ID: <93489.c1875568192@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-1875568192
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had an another go trying to troubleshoot my Nouveau issue. Didn't get it working, but gained a bit of insight of the problem so decided to share it here.

Someone was having very similar problems [here](https://forums.gentoo.org/viewtopic-p-8443698.html). In the same spirit, I spent time reading my `journalctl -b --no-hostname | less`. The driver does load but doesn't support my chipset:
```
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]: (II) [drm] nouveau interface version: 1.3.1
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]: (EE) Unknown chipset: NV167
```

. It does support some other chipsets though:

```
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]: (II) NOUVEAU driver
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]: (II) NOUVEAU driver for NVIDIA chipset families :
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         RIVA TNT            (NV04)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         RIVA TNT2           (NV05)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 256         (NV10)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 2           (NV11, NV15)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 4MX         (NV17, NV18)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 3           (NV20)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 4Ti         (NV25, NV28)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce FX          (NV3x)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 6           (NV4x)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 7           (G7x)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 8           (G8x)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce 9           (G9x)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce GTX 2xx/3xx (GT2xx)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce GTX 4xx/5xx (GFxxx)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce GTX 6xx/7xx (GKxxx)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce GTX 9xx     (GMxxx)
tammi 03 16:32:55 /nix/store/y5s10jdrni1gacvncwd9v96ca6ciyjz0-gdm-45.0.1/libexec/gdm-x-session[2017]:         GeForce GTX 10xx    (GPxxx)
```

. Even earlier in the log it turns out it's because lack of firmware (a few non-Nouveau lines hand-removed from between):

```
tammi 03 16:32:43 kernel: nouveau: detected PR support, will not use DSM
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: NVIDIA TU117 (167000a1)
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: bios: version 90.17.3d.00.80
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: pmu: firmware unavailable
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: fb: 4096 MiB GDDR5
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: DRM: VRAM: 4096 MiB
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: DRM: GART: 536870912 MiB
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: DRM: BIT table 'A' not found
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: DRM: BIT table 'L' not found
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: DRM: Pointer to TMDS table not found
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: DRM: DCB version 4.1
tammi 03 16:32:43 kernel: nouveau 0000:01:00.0: DRM: MM: using COPY for buffer copies
```

. The strange thing is, I *do* have tu117 in `/run/current-system/firmware/nvidia/`, and it's files are also listed if I do `modinfo nouveau`. One thing I notice is the symbolic link `gsp.xz` in tu117 directory, that is supposed to point to a directory in the neighbouring tu116 directory, is broken. Could potentially be the reason but seems unlikely, as the drivers tu116 represents also aren''t listed in working nouveau drivers yet it's directory contains no broken links.

I didn't come up with any fix attempts except explicitly enabling redistributable firmware, to no effect.
