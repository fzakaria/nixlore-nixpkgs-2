From: "Manueljlin" <Manueljlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X.org no longer starts after installing the propietary Nvidia driver
Date: Sat, 25 Jun 2022 14:19:07 +0000
Message-ID: <179021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179021
X-GitHub-Login: Manueljlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing the propietary Nvidia driver and rebooting, X can't find any screen and SDDM 'fails to read display number from pipe'. Thankfully, Wayland still works by running `startplasma-wayland` after logging in from the tty.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Nvidia driver
2. Reboot to an empty tty

### Expected behavior
X.org starts and SDDM is launched

### Additional context

#### System info
Operating System: NixOS 22.05
KDE Plasma Version: 5.24.5
KDE Frameworks Version: 5.93.0
Qt Version: 5.15.3
Kernel Version: 5.15.47 (64-bit)

Processors: 8 × Intel® Core™ i7-10510U CPU @ 1.80GHz
Memory: 15.4 GiB of RAM

iGPU: Mesa Intel® UHD Graphics
dGPU: Nvidia GeForce MX250

---

#### Snippet of `configuration.nix`
```nix
{
# . . .
  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Enable Nvidia propietary driver
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.opengl.enable = true;
# . . .
}
```
---

#### Output of `systemctl status display-manager.service`
```console
● display-manager.service - X11 Server
     Loaded: loaded (/etc/systemd/system/display-manager.service; linked; vendor preset: enabled)
     Active: active (running) since Sat 2022-06-25 14:50:00 CEST; 52min ago
    Process: 1075 ExecStartPre=/nix/store/sdcwb6q00y19r3wn4q525f3w0prq82pz-unit-script-display-manager-pre-start/bin/display-manager-pre-start (code=exited,>
   Main PID: 1077 (.sddm-wrapped)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 2 (limit: 18944)
     Memory: 1.9M
        CPU: 49ms
     CGroup: /system.slice/display-manager.service
             └─1077 /run/current-system/sw/bin/sddm

Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE) no screens found(EE)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Please consult the The X.Org Foundation support
Jun 25 14:50:00 nixos xserver-wrapper[1081]:          at http://wiki.x.org
Jun 25 14:50:00 nixos xserver-wrapper[1081]:  for help.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE) Please also check the log file at "/dev/null" for additional information.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE) Server terminated with error (1). Closing log file.
Jun 25 14:50:00 nixos sddm[1077]: Failed to read display number from pipe
Jun 25 14:50:00 nixos sddm[1077]: Could not start Display server on vt 7
```
---

#### Snippet of `journalctl -u display-manager`
```console
-- Boot ca4c08f9b8f745ab9bc0809acf6aa6f4 --
Jun 25 14:47:02 nixos systemd[1]: Starting X11 Server...
Jun 25 14:47:02 nixos systemd[1]: Started X11 Server.
Jun 25 14:47:02 nixos sddm[956]: Initializing...
Jun 25 14:47:02 nixos sddm[956]: Starting...
Jun 25 14:47:02 nixos sddm[956]: Logind interface found
Jun 25 14:47:02 nixos sddm[956]: Adding new display on vt 7 ...
Jun 25 14:47:02 nixos sddm[956]: Loading theme configuration from ""
Jun 25 14:47:02 nixos sddm[956]: Display server starting...
Jun 25 14:47:02 nixos sddm[956]: Adding cookie to "/var/run/sddm/{2c9fa07c-40be-4ce8-b630-99b86d71b503}"
Jun 25 14:47:02 nixos sddm[956]: Running: /nix/store/72sybdfadg0nryigqpnp8nd96ndicjsd-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{2c9fa07c-40be-4ce8-b630-99b86d71b503} -background none -noreset -displayfd 17 -seat seat0 vt7
Jun 25 14:47:02 nixos xserver-wrapper[959]: X.Org X Server 1.20.14
Jun 25 14:47:02 nixos xserver-wrapper[959]: X Protocol Version 11, Revision 0
Jun 25 14:47:02 nixos xserver-wrapper[959]: Build Operating System: Nix
Jun 25 14:47:02 nixos xserver-wrapper[959]: Current Operating System: Linux nixos 5.15.47 #1-NixOS SMP Tue Jun 14 16:36:28 UTC 2022 x86_64
Jun 25 14:47:02 nixos xserver-wrapper[959]: Kernel command line: initrd=\efi\nixos\aiz6l671spgid11yvssrfhdw62ba8vzg-initrd-linux-5.15.47-initrd.efi init=/nix/store/hilnfvb8s3dg4xagqhnvfsqfnnsyw3sn-nixos-system-nixos-22.05.1191.ccf8bdf7262/init loglevel=4
Jun 25 14:47:02 nixos xserver-wrapper[959]: Build Date: 15 December 2021  07:01:53PM
Jun 25 14:47:02 nixos xserver-wrapper[959]:  
Jun 25 14:47:02 nixos xserver-wrapper[959]: Current version of pixman: 0.38.4
Jun 25 14:47:02 nixos xserver-wrapper[959]:         Before reporting problems, check http://wiki.x.org
Jun 25 14:47:02 nixos xserver-wrapper[959]:         to make sure that you have the latest version.
Jun 25 14:47:02 nixos xserver-wrapper[959]: Markers: (--) probed, (**) from config file, (==) default setting,
Jun 25 14:47:02 nixos xserver-wrapper[959]:         (++) from command line, (!!) notice, (II) informational,
Jun 25 14:47:02 nixos xserver-wrapper[959]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 25 14:47:02 nixos xserver-wrapper[959]: (++) Log file: "/dev/null", Time: Sat Jun 25 14:47:02 2022
Jun 25 14:47:02 nixos xserver-wrapper[959]: (++) Using config file: "/nix/store/z62fm97l1d84314nbf3pxryd0yw7ng4i-xserver.conf"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) Using system config directory "/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/share/X11/xorg.conf.d"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) ServerLayout "Layout[all]"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (**) |-->Screen "Screen-nvidia[0]" (0)
Jun 25 14:47:02 nixos xserver-wrapper[959]: (**) |   |-->Monitor "<default monitor>"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (**) |   |-->Device "Device-nvidia[0]"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) No monitor specified for screen "Screen-nvidia[0]".
Jun 25 14:47:02 nixos xserver-wrapper[959]:         Using a default monitor configuration.
Jun 25 14:47:02 nixos xserver-wrapper[959]: (**) Option "DontZap" "on"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (**) Option "AllowMouseOpenFail" "on"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) Automatically adding devices
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) Automatically enabling devices
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) Automatically adding GPU devices
Jun 25 14:47:02 nixos xserver-wrapper[959]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Jun 25 14:47:02 nixos xserver-wrapper[959]: (**) FontPath set to:
Jun 25 14:47:02 nixos xserver-wrapper[959]:         /nix/store/cf0lcycy8g1qm6bgf6ijzl08n5ifxmmz-unifont-14.0.03/share/fonts,
Jun 25 14:47:02 nixos xserver-wrapper[959]:         /nix/store/3la5pm94z7nlmyvncn0qkv77mas5c25m-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Jun 25 14:47:02 nixos xserver-wrapper[959]:         /nix/store/qk3br1a95ngadpvfvnaf5yplg0x46iah-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Jun 25 14:47:02 nixos xserver-wrapper[959]:         /nix/store/0hpy7pjzfzjk33zfm61xfvaghgwbjj79-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jun 25 14:47:02 nixos xserver-wrapper[959]:         /nix/store/jjld7x4f77vqn6kbs7riv3mp0nrf2k07-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Jun 25 14:47:02 nixos xserver-wrapper[959]: (**) ModulePath set to "/nix/store/yh3lmbihjznj4q68m3hz30xq6y3s4y4y-nvidia-x11-515.48.07-5.15.47-bin/lib/xorg/modules/extensions,/nix/store/yh3lmbihjznj4q68m3hz30xq6y3s4y4y-nvidia-x11-515.48.07-5.15.47-bin/lib/xorg/modules/drivers,/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules,/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/extensions,/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/drivers,/nix/store/fqacqvyn0j5kzfx8m10jwv7b9x179bcz-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/n595pmlhaw1cv5sym4n92xzk4i7qi2ll-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) The server relies on udev to provide the list of input devices.
Jun 25 14:47:02 nixos xserver-wrapper[959]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loader magic: 0x62cd40
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Module ABI versions:
Jun 25 14:47:02 nixos xserver-wrapper[959]:         X.Org ANSI C Emulation: 0.4
Jun 25 14:47:02 nixos xserver-wrapper[959]:         X.Org Video Driver: 24.1
Jun 25 14:47:02 nixos xserver-wrapper[959]:         X.Org XInput driver : 24.1
Jun 25 14:47:02 nixos xserver-wrapper[959]:         X.Org Server Extension : 10.0
Jun 25 14:47:02 nixos xserver-wrapper[959]: (++) using VT number 7
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) xfree86: Adding drm device (/dev/dri/card1)
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) xfree86: Adding drm device (/dev/dri/card0)
Jun 25 14:47:02 nixos xserver-wrapper[959]: (--) PCI:*(0@0:2:0) 8086:9b41:1043:13ff rev 2, Mem @ 0xc2000000/16777216, 0xa0000000/268435456, I/O @ 0x00004000/64, BIOS @ 0x????????/131072
Jun 25 14:47:02 nixos xserver-wrapper[959]: (--) PCI: (2@0:0:0) 10de:1d52:1043:13ff rev 161, Mem @ 0xc3000000/16777216, 0xb0000000/268435456, 0xc0000000/33554432, I/O @ 0x00003000/128, BIOS @ 0x????????/524288
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Open ACPI successful (/var/run/acpid.socket)
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) "glx" will be loaded by default.
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) LoadModule: "glx"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loading /nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/extensions/libglx.so
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Module glx: vendor="X.Org Foundation"
Jun 25 14:47:02 nixos xserver-wrapper[959]:         compiled for 1.20.14, module version = 1.0.0
Jun 25 14:47:02 nixos xserver-wrapper[959]:         ABI class: X.Org Server Extension, version 10.0
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) LoadModule: "nvidia"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loading /nix/store/yh3lmbihjznj4q68m3hz30xq6y3s4y4y-nvidia-x11-515.48.07-5.15.47-bin/lib/xorg/modules/drivers/nvidia_drv.so
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Module nvidia: vendor="NVIDIA Corporation"
Jun 25 14:47:02 nixos xserver-wrapper[959]:         compiled for 1.6.99.901, module version = 1.0.0
Jun 25 14:47:02 nixos xserver-wrapper[959]:         Module class: X.Org Video Driver
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) NVIDIA dlloader X Driver  515.48.07  Fri May 27 03:23:48 UTC 2022
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loading sub module "fb"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) LoadModule: "fb"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loading /nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/libfb.so
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Module fb: vendor="X.Org Foundation"
Jun 25 14:47:02 nixos xserver-wrapper[959]:         compiled for 1.20.14, module version = 1.0.0
Jun 25 14:47:02 nixos xserver-wrapper[959]:         ABI class: X.Org ANSI C Emulation, version 0.4
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loading sub module "wfb"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) LoadModule: "wfb"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loading /nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/libwfb.so
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Module wfb: vendor="X.Org Foundation"
Jun 25 14:47:02 nixos xserver-wrapper[959]:         compiled for 1.20.14, module version = 1.0.0
Jun 25 14:47:02 nixos xserver-wrapper[959]:         ABI class: X.Org ANSI C Emulation, version 0.4
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Loading sub module "ramdac"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) LoadModule: "ramdac"
Jun 25 14:47:02 nixos xserver-wrapper[959]: (II) Module "ramdac" already built-in
Jun 25 14:47:02 nixos xserver-wrapper[959]: (EE) No devices detected.
Jun 25 14:47:02 nixos xserver-wrapper[959]: (EE)
Jun 25 14:47:02 nixos xserver-wrapper[959]: Fatal server error:
Jun 25 14:47:02 nixos xserver-wrapper[959]: (EE) no screens found(EE)
Jun 25 14:47:02 nixos xserver-wrapper[959]: (EE)
Jun 25 14:47:02 nixos xserver-wrapper[959]: Please consult the The X.Org Foundation support
Jun 25 14:47:02 nixos xserver-wrapper[959]:          at http://wiki.x.org
Jun 25 14:47:02 nixos xserver-wrapper[959]:  for help.
Jun 25 14:47:02 nixos xserver-wrapper[959]: (EE) Please also check the log file at "/dev/null" for additional information.
Jun 25 14:47:02 nixos xserver-wrapper[959]: (EE)
Jun 25 14:47:02 nixos xserver-wrapper[959]: (EE) Server terminated with error (1). Closing log file.
Jun 25 14:47:02 nixos sddm[956]: Failed to read display number from pipe
Jun 25 14:47:02 nixos sddm[956]: Could not start Display server on vt 7
Jun 25 14:50:00 nixos sddm[956]: Signal received: SIGTERM
Jun 25 14:50:00 nixos systemd[1]: Stopping X11 Server...
Jun 25 14:50:00 nixos systemd[1]: display-manager.service: Deactivated successfully.
Jun 25 14:50:00 nixos systemd[1]: Stopped X11 Server.
Jun 25 14:50:00 nixos systemd[1]: display-manager.service: Consumed 45ms CPU time, read 22.3M from disk, written 0B to disk, no IP traffic.
Jun 25 14:50:00 nixos systemd[1]: Starting X11 Server...
Jun 25 14:50:00 nixos systemd[1]: Started X11 Server.
Jun 25 14:50:00 nixos sddm[1077]: Initializing...
Jun 25 14:50:00 nixos sddm[1077]: Starting...
Jun 25 14:50:00 nixos sddm[1077]: Logind interface found
Jun 25 14:50:00 nixos sddm[1077]: Adding new display on vt 7 ...
Jun 25 14:50:00 nixos sddm[1077]: Loading theme configuration from ""
Jun 25 14:50:00 nixos sddm[1077]: Display server starting...
Jun 25 14:50:00 nixos sddm[1077]: Adding cookie to "/var/run/sddm/{1117da9d-2625-4220-8692-43019430f2a5}"
Jun 25 14:50:00 nixos sddm[1077]: Running: /nix/store/72sybdfadg0nryigqpnp8nd96ndicjsd-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{1117da9d-2625-4220-8692-43019430f2a5} -background none -noreset -displayfd 17 -seat seat0 vt7
Jun 25 14:50:00 nixos xserver-wrapper[1081]: X.Org X Server 1.20.14
Jun 25 14:50:00 nixos xserver-wrapper[1081]: X Protocol Version 11, Revision 0
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Build Operating System: Nix
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Current Operating System: Linux nixos 5.15.47 #1-NixOS SMP Tue Jun 14 16:36:28 UTC 2022 x86_64
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Kernel command line: initrd=\efi\nixos\aiz6l671spgid11yvssrfhdw62ba8vzg-initrd-linux-5.15.47-initrd.efi init=/nix/store/hilnfvb8s3dg4xagqhnvfsqfnnsyw3sn-nixos-system-nixos-22.05.1191.ccf8bdf7262/init loglevel=4
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Build Date: 15 December 2021  07:01:53PM
Jun 25 14:50:00 nixos xserver-wrapper[1081]:  
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Current version of pixman: 0.38.4
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         Before reporting problems, check http://wiki.x.org
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         to make sure that you have the latest version.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Markers: (--) probed, (**) from config file, (==) default setting,
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         (++) from command line, (!!) notice, (II) informational,
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (++) Log file: "/dev/null", Time: Sat Jun 25 14:50:00 2022
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (++) Using config file: "/nix/store/z62fm97l1d84314nbf3pxryd0yw7ng4i-xserver.conf"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) Using system config directory "/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/share/X11/xorg.conf.d"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) ServerLayout "Layout[all]"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (**) |-->Screen "Screen-nvidia[0]" (0)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (**) |   |-->Monitor "<default monitor>"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (**) |   |-->Device "Device-nvidia[0]"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) No monitor specified for screen "Screen-nvidia[0]".
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         Using a default monitor configuration.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (**) Option "DontZap" "on"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (**) Option "AllowMouseOpenFail" "on"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) Automatically adding devices
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) Automatically enabling devices
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) Automatically adding GPU devices
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (**) FontPath set to:
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         /nix/store/cf0lcycy8g1qm6bgf6ijzl08n5ifxmmz-unifont-14.0.03/share/fonts,
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         /nix/store/3la5pm94z7nlmyvncn0qkv77mas5c25m-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         /nix/store/qk3br1a95ngadpvfvnaf5yplg0x46iah-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         /nix/store/0hpy7pjzfzjk33zfm61xfvaghgwbjj79-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         /nix/store/jjld7x4f77vqn6kbs7riv3mp0nrf2k07-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (**) ModulePath set to "/nix/store/yh3lmbihjznj4q68m3hz30xq6y3s4y4y-nvidia-x11-515.48.07-5.15.47-bin/lib/xorg/modules/extensions,/nix/store/yh3lmbihjznj4q68m3hz30xq6y3s4y4y-nvidia-x11-515.48.07-5.15.47-bin/lib/xorg/modules/drivers,/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules,/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/extensions,/nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/drivers,/nix/store/fqacqvyn0j5kzfx8m10jwv7b9x179bcz-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/n595pmlhaw1cv5sym4n92xzk4i7qi2ll-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) The server relies on udev to provide the list of input devices.
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loader magic: 0x62cd40
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Module ABI versions:
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         X.Org ANSI C Emulation: 0.4
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         X.Org Video Driver: 24.1
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         X.Org XInput driver : 24.1
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         X.Org Server Extension : 10.0
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (++) using VT number 7
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) xfree86: Adding drm device (/dev/dri/card1)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) xfree86: Adding drm device (/dev/dri/card0)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (--) PCI:*(0@0:2:0) 8086:9b41:1043:13ff rev 2, Mem @ 0xc2000000/16777216, 0xa0000000/268435456, I/O @ 0x00004000/64, BIOS @ 0x????????/131072
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (--) PCI: (2@0:0:0) 10de:1d52:1043:13ff rev 161, Mem @ 0xc3000000/16777216, 0xb0000000/268435456, 0xc0000000/33554432, I/O @ 0x00003000/128, BIOS @ 0x????????/524288
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Open ACPI successful (/var/run/acpid.socket)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) "glx" will be loaded by default.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) LoadModule: "glx"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loading /nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/extensions/libglx.so
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Module glx: vendor="X.Org Foundation"
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         compiled for 1.20.14, module version = 1.0.0
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         ABI class: X.Org Server Extension, version 10.0
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) LoadModule: "nvidia"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loading /nix/store/yh3lmbihjznj4q68m3hz30xq6y3s4y4y-nvidia-x11-515.48.07-5.15.47-bin/lib/xorg/modules/drivers/nvidia_drv.so
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Module nvidia: vendor="NVIDIA Corporation"
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         compiled for 1.6.99.901, module version = 1.0.0
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         Module class: X.Org Video Driver
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) NVIDIA dlloader X Driver  515.48.07  Fri May 27 03:23:48 UTC 2022
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loading sub module "fb"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) LoadModule: "fb"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loading /nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/libfb.so
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Module fb: vendor="X.Org Foundation"
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         compiled for 1.20.14, module version = 1.0.0
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         ABI class: X.Org ANSI C Emulation, version 0.4
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loading sub module "wfb"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) LoadModule: "wfb"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loading /nix/store/x2k1pkr48vh7mrf6jx62nrr6b6qdybf5-xorg-server-1.20.14/lib/xorg/modules/libwfb.so
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Module wfb: vendor="X.Org Foundation"
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         compiled for 1.20.14, module version = 1.0.0
Jun 25 14:50:00 nixos xserver-wrapper[1081]:         ABI class: X.Org ANSI C Emulation, version 0.4
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Loading sub module "ramdac"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) LoadModule: "ramdac"
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (II) Module "ramdac" already built-in
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE) No devices detected.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Fatal server error:
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE) no screens found(EE)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: Please consult the The X.Org Foundation support
Jun 25 14:50:00 nixos xserver-wrapper[1081]:          at http://wiki.x.org
Jun 25 14:50:00 nixos xserver-wrapper[1081]:  for help.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE) Please also check the log file at "/dev/null" for additional information.
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE)
Jun 25 14:50:00 nixos xserver-wrapper[1081]: (EE) Server terminated with error (1). Closing log file.
Jun 25 14:50:00 nixos sddm[1077]: Failed to read display number from pipe
Jun 25 14:50:00 nixos sddm[1077]: Could not start Display server on vt 7
```
---

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[manueljlin@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1191.ccf8bdf7262`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(manueljlin): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179021
