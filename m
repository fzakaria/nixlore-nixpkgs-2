From: "Feliix42" <Feliix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg-server fails to start on 22.05: "no screens found"
Date: Wed, 15 Jun 2022 15:20:35 +0000
Message-ID: <177775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177775
X-GitHub-Login: Feliix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After upgrading to `nixos-22.05` from `21.11`, `xorg-server` fails to start on boot. This manifests for me in the `sddm` display manager not starting and instead erroring with the message
> Fatal server error:
> (EE) no screens found(EE)

The full `display-manager.service` log is pasted at the bottom of the issue.

I'm aware that there was a discussion of this issue before on [Discourse](https://discourse.nixos.org/t/gui-not-starting-after-upgrade-to-22-05/19534) and that others seemed to have this problem as well, but were able to solve it by updating to the new, patched version of `xorg-server`. However, I verified just now that the current `22.05` branch is still not working for me.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update the system's nixos channel from `21.11` to `22.05`
2. Generate a new system configuration using `sudo nixos-rebuild boot --upgrade`
3. Reboot the machine

### Expected behavior
The `sddm` display manager starts.

<s>### Screenshots</s>

### Additional context

- My CPU is an Intel(R) Core(TM) i7-10510U CPU @ 1.80GHz.
- My system configuration can be found [here](https://github.com/Feliix42/dotfiles/tree/main/entropy/nixos).

### Notify maintainers

I'm not 100% certain whom to ping here, but I'm grateful for suggestions!

### Metadata
```console
felix@entropy ~> nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/ym48rw2727g45akp4bd6bgng9wwil5y5-nix-info
copying path '/nix/store/ym48rw2727g45akp4bd6bgng9wwil5y5-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.118, NixOS, 21.11 (Porcupine), 21.11.337820.07a8317a793`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-22.05.915.9ff91ce2e4c, nixos-unstable-22.11pre385289.6616de389ed"`
 - channels(felix): `"home-manager-22.05, nixos-22.05.866.1f8d88087a3, nixpkgs-22.11pre384898.72b1ec0a79b"`
 - nixpkgs: `/home/felix/.nix-defexpr/channels/nixpkgs`
```
(note that I had to boot my last 21.11 configuration to write this issue)

---
Full `display-manager.service` log:
```log
-- Journal begins at Thu 2021-11-18 08:50:59 CET, ends at Wed 2022-06-15 16:53:47 CEST. --
Jun 15 16:46:28 entropy systemd[1]: Starting X11 Server...
Jun 15 16:46:28 entropy systemd[1]: Started X11 Server.
Jun 15 16:46:28 entropy sddm[1511]: Initializing...
Jun 15 16:46:28 entropy sddm[1511]: Starting...
Jun 15 16:46:28 entropy sddm[1511]: Logind interface found
Jun 15 16:46:28 entropy sddm[1511]: Adding new display on vt 7 ...
Jun 15 16:46:28 entropy sddm[1511]: Loading theme configuration from ""
Jun 15 16:46:28 entropy sddm[1511]: Display server starting...
Jun 15 16:46:28 entropy sddm[1511]: Adding cookie to "/var/run/sddm/{14bcb5bd-1d0a-49dd-9362-cbfe5784ea32}"
Jun 15 16:46:28 entropy sddm[1511]: Running: /nix/store/3fdsrnv53lp6hm0h1azwqzwf5hir0dk0-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{14bcb5bd-1d0a-49dd-9362-cbfe5784ea32} -background none -noreset -displayfd 17 -seat seat0 vt7
Jun 15 16:46:28 entropy xserver-wrapper[1530]: X.Org X Server 1.20.14
Jun 15 16:46:28 entropy xserver-wrapper[1530]: X Protocol Version 11, Revision 0
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Build Operating System: Nix
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Current Operating System: Linux entropy 5.15.46 #1-NixOS SMP Thu Jun 9 08:23:32 UTC 2022 x86_64
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Kernel command line: initrd=\efi\nixos\79pg6nq6r4kvw6yf1rnxml7vgsfq90p6-initrd-linux-5.15.46-initrd.efi init=/nix/store/606cs1gg62i7h1y6cnywsl495v6sb78k-nixos-system-entropy-22.05.915.9ff91ce2e4c/init loglevel=4
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Build Date: 15 December 2021  07:01:53PM
Jun 15 16:46:28 entropy xserver-wrapper[1530]:  
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Current version of pixman: 0.38.4
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Before reporting problems, check http://wiki.x.org
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         to make sure that you have the latest version.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Markers: (--) probed, (**) from config file, (==) default setting,
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         (++) from command line, (!!) notice, (II) informational,
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (++) Log file: "/dev/null", Time: Wed Jun 15 16:46:28 2022
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (++) Using config file: "/nix/store/g94hxyl3mdpx3i9m1z9h04mcrkj1cjbj-xserver.conf"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) Using system config directory "/nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/share/X11/xorg.conf.d"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) ServerLayout "Layout[all]"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |-->Screen "Screen-amdgpu[0]" (0)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Monitor "<default monitor>"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Device "Device-amdgpu[0]"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) No monitor specified for screen "Screen-amdgpu[0]".
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Using a default monitor configuration.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |-->Screen "Screen-radeon[0]" (1)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Monitor "<default monitor>"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Device "Device-radeon[0]"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) No monitor specified for screen "Screen-radeon[0]".
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Using a default monitor configuration.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |-->Screen "Screen-nouveau[0]" (2)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Monitor "<default monitor>"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Device "Device-nouveau[0]"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) No monitor specified for screen "Screen-nouveau[0]".
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Using a default monitor configuration.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |-->Screen "Screen-modesetting[0]" (3)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Monitor "<default monitor>"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Device "Device-modesetting[0]"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) No monitor specified for screen "Screen-modesetting[0]".
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Using a default monitor configuration.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |-->Screen "Screen-fbdev[0]" (4)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Monitor "<default monitor>"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) |   |-->Device "Device-fbdev[0]"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) No monitor specified for screen "Screen-fbdev[0]".
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Using a default monitor configuration.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) Option "DontZap" "on"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) Option "AllowMouseOpenFail" "on"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) Automatically adding devices
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) Automatically enabling devices
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) Automatically adding GPU devices
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) FontPath set to:
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         /nix/store/mvk6fchdw9p277i6nzr9kdq8dx54i11m-unifont-14.0.03/share/fonts,
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         /nix/store/8ws90002k1fvh0vxb93gbm5z0cpyxhj9-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         /nix/store/d6lxjbp4nkkc38mvq18kski21vgmrg0l-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         /nix/store/9nipfr5ph8y68cb4axl4ywcv5z6qqsij-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         /nix/store/66fzxwi78dnh7crpspj37yzpc0lfvyc8-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (**) ModulePath set to "/nix/store/ji7q33k2hv5jw2scf4xr1zbcyzlnwmsg-xf86-video-amdgpu-21.0.0/lib/xorg/modules/drivers,/nix/store/l1qxb0qgkgyx97cw9wcn4hg6f8w3hhny-xf86-video-ati-5eba006e4129e8015b822f9e1d2f1e613e252cda/lib/xorg/modules/drivers,/nix/store/f3x08ggm6d0cxjdfjq6v69bza77kdxvc-xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268/lib/xorg/modules/drivers,/nix/store/s27nyr37m3k0hz6538mwsq0c5jmsh92w-xf86-video-fbdev-0.5.0/lib/xorg/modules/drivers,/nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/lib/xorg/modules,/nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/lib/xorg/modules/drivers,/nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/lib/xorg/modules/extensions,/nix/store/zix5lgzfzaax0kyb9alv9bydyas1i019-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/xp5xrkxvdspi3h2w5rww9wvyl283rb11-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) The server relies on udev to provide the list of input devices.
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loader magic: 0x62cd40
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module ABI versions:
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         X.Org ANSI C Emulation: 0.4
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         X.Org Video Driver: 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         X.Org XInput driver : 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         X.Org Server Extension : 10.0
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (++) using VT number 7
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) xfree86: Adding drm device (/dev/dri/card1)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (--) PCI:*(0@0:2:0) 8086:9b41:17aa:22b0 rev 2, Mem @ 0xed000000/16777216, 0xd0000000/268435456, I/O @ 0x00004000/64, BIOS @ 0x????????/131072
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (--) PCI: (45@0:0:0) 10de:1d16:17aa:22b0 rev 161, Mem @ 0xee000000/16777216, 0xb0000000/268435456, 0xc0000000/33554432, I/O @ 0x00003000/128
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) "glx" will be loaded by default.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "glx"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/lib/xorg/modules/extensions/libglx.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module glx: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 1.0.0
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Server Extension, version 10.0
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "amdgpu"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/ji7q33k2hv5jw2scf4xr1zbcyzlnwmsg-xf86-video-amdgpu-21.0.0/lib/xorg/modules/drivers/amdgpu_drv.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module amdgpu: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 21.0.0
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Module class: X.Org Video Driver
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Video Driver, version 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "ati"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/l1qxb0qgkgyx97cw9wcn4hg6f8w3hhny-xf86-video-ati-5eba006e4129e8015b822f9e1d2f1e613e252cda/lib/xorg/modules/drivers/ati_drv.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module ati: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 19.1.0
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Module class: X.Org Video Driver
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Video Driver, version 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "nouveau"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/f3x08ggm6d0cxjdfjq6v69bza77kdxvc-xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268/lib/xorg/modules/drivers/nouveau_drv.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module nouveau: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 1.0.17
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Module class: X.Org Video Driver
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Video Driver, version 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "modesetting"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/lib/xorg/modules/drivers/modesetting_drv.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module modesetting: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 1.20.14
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Module class: X.Org Video Driver
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Video Driver, version 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "fbdev"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/s27nyr37m3k0hz6538mwsq0c5jmsh92w-xf86-video-fbdev-0.5.0/lib/xorg/modules/drivers/fbdev_drv.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module fbdev: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 0.5.0
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         Module class: X.Org Video Driver
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Video Driver, version 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) AMDGPU: Driver for AMD Radeon:
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         All GPUs supported by the amdgpu kernel driver
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) NOUVEAU driver
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) NOUVEAU driver for NVIDIA chipset families :
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         RIVA TNT            (NV04)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         RIVA TNT2           (NV05)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 256         (NV10)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 2           (NV11, NV15)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 4MX         (NV17, NV18)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 3           (NV20)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 4Ti         (NV25, NV28)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce FX          (NV3x)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 6           (NV4x)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 7           (G7x)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 8           (G8x)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce 9           (G9x)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce GTX 2xx/3xx (GT2xx)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce GTX 4xx/5xx (GFxxx)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce GTX 6xx/7xx (GKxxx)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce GTX 9xx     (GMxxx)
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         GeForce GTX 10xx    (GPxxx)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) modesetting: Driver for Modesetting Kernel Drivers: kms
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) FBDEV: driver for framebuffer: fbdev
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) open /dev/dri/card0: No such file or directory
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (WW) Falling back to old probe method for modesetting
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) open /dev/dri/card0: No such file or directory
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading sub module "fbdevhw"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "fbdevhw"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/lib/xorg/modules/libfbdevhw.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module fbdevhw: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 0.0.2
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Video Driver, version 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) Unable to find a valid framebuffer device
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (WW) Falling back to old probe method for fbdev
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading sub module "fbdevhw"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) LoadModule: "fbdevhw"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Loading /nix/store/w0p7kk41rlk3njzjvd4zfzjq1vpdsmg2-xorg-server-1.20.14/lib/xorg/modules/libfbdevhw.so
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) Module fbdevhw: vendor="X.Org Foundation"
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         compiled for 1.20.14, module version = 0.0.2
Jun 15 16:46:28 entropy xserver-wrapper[1530]:         ABI class: X.Org Video Driver, version 24.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) open /dev/fb0: No such file or directory
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) [drm] nouveau interface version: 1.3.1
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) Screen 0 deleted because of no matching config section.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) UnloadModule: "modesetting"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) Screen 0 deleted because of no matching config section.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) UnloadModule: "fbdev"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (II) UnloadSubModule: "fbdevhw"
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) Device(s) detected, but none match those in the config file.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Fatal server error:
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) no screens found(EE)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: Please consult the The X.Org Foundation support
Jun 15 16:46:28 entropy xserver-wrapper[1530]:          at http://wiki.x.org
Jun 15 16:46:28 entropy xserver-wrapper[1530]:  for help.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) Please also check the log file at "/dev/null" for additional information.
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE)
Jun 15 16:46:28 entropy xserver-wrapper[1530]: (EE) Server terminated with error (1). Closing log file.
Jun 15 16:46:28 entropy sddm[1511]: Failed to read display number from pipe
Jun 15 16:46:28 entropy sddm[1511]: Could not start Display server on vt 7
Jun 15 16:48:00 entropy systemd[1]: Stopping X11 Server...
Jun 15 16:48:00 entropy sddm[1511]: Signal received: SIGTERM
Jun 15 16:48:00 entropy systemd[1]: display-manager.service: Deactivated successfully.
Jun 15 16:48:00 entropy systemd[1]: Stopped X11 Server.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177775
