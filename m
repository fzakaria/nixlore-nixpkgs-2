From: "engblom" <engblom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa backporting
Date: Sat, 08 Jan 2022 14:08:03 +0000
Message-ID: <153859.c1008002273@nixpkgs.nixlore.dev>
In-Reply-To: <153859@nixpkgs.nixlore.dev>
References: <153859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153859#issuecomment-1008002273
X-GitHub-Login: engblom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some months ago I found bug reports related to this, but sadly regardless of how I search I can not find them anymore. I mostly experience this problem with Firefox, even thou while I still used Ubuntu I experienced it also sometimes in Wine when it handled transparency. This with transparency has not been a problem in Nixos.

I have some strange combination of two graphics adapter (from lspci):
00:02.0 VGA compatible controller: Intel Corporation CometLake-U GT2 [UHD Graphics] (rev 02)
01:00.0 Display controller: Advanced Micro Devices, Inc. [AMD/ATI] Topaz XT [Radeon R7 M260/M265 / M340/M360 / M440/M445 / 530/535 / 620/625 Mobile] (rev c3)

Xorg.0.log (with nixos-unstable, which for me fixes the problem):

[    18.612]
X.Org X Server 1.20.13
X Protocol Version 11, Revision 0
[    18.612] Build Operating System: Nix
[    18.612] Current Operating System: Linux vivaldi 5.10.89 #1-NixOS SMP Wed Dec 29 11:26:08 UTC 2021 x86_64
[    18.612] Kernel command line: initrd=\efi\nixos\sgacap8l43c4kqmlfdm7019qkp9i0i74-initrd-linux-5.10.89-initrd.efi init=/nix/store/205hgj3nbzvcmrqn7fzrkzldy386803c-nixos-system-vivaldi-22.05pre343321.78cd22c1b86/init loglevel=4
[    18.612] Build Date: 29 July 2021  06:48:50PM
[    18.612]
[    18.613] Current version of pixman: 0.38.4
[    18.613] 	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
[    18.613] Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[    18.613] (==) Log file: "/home/lars/.local/share/xorg/Xorg.0.log", Time: Tue Jan  4 17:54:10 2022
[    18.613] (++) Using config file: "/nix/store/jijx7dapcfwqarxydckx5qnrprdw4g10-xserver.conf"
[    18.613] (==) Using config directory: "/etc/X11/xorg.conf.d"
[    18.614] (==) Using system config directory "/nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/share/X11/xorg.conf.d"
[    18.615] (==) ServerLayout "Layout[all]"
[    18.615] (**) |-->Screen "Screen-amdgpu[0]" (0)
[    18.615] (**) |   |-->Monitor "<default monitor>"
[    18.616] (**) |   |-->Device "Device-amdgpu[0]"
[    18.616] (==) No monitor specified for screen "Screen-amdgpu[0]".
	Using a default monitor configuration.
[    18.616] (**) |-->Screen "Screen-radeon[0]" (1)
[    18.616] (**) |   |-->Monitor "<default monitor>"
[    18.617] (**) |   |-->Device "Device-radeon[0]"
[    18.617] (==) No monitor specified for screen "Screen-radeon[0]".
	Using a default monitor configuration.
[    18.617] (**) |-->Screen "Screen-nouveau[0]" (2)
[    18.617] (**) |   |-->Monitor "<default monitor>"
[    18.617] (**) |   |-->Device "Device-nouveau[0]"
[    18.617] (==) No monitor specified for screen "Screen-nouveau[0]".
	Using a default monitor configuration.
[    18.617] (**) |-->Screen "Screen-modesetting[0]" (3)
[    18.617] (**) |   |-->Monitor "<default monitor>"
[    18.618] (**) |   |-->Device "Device-modesetting[0]"
[    18.618] (==) No monitor specified for screen "Screen-modesetting[0]".
	Using a default monitor configuration.
[    18.618] (**) |-->Screen "Screen-fbdev[0]" (4)
[    18.618] (**) |   |-->Monitor "<default monitor>"
[    18.618] (**) |   |-->Device "Device-fbdev[0]"
[    18.618] (==) No monitor specified for screen "Screen-fbdev[0]".
	Using a default monitor configuration.
[    18.618] (**) Option "DontZap" "on"
[    18.618] (**) Option "AllowMouseOpenFail" "on"
[    18.618] (==) Automatically adding devices
[    18.618] (==) Automatically enabling devices
[    18.618] (==) Automatically adding GPU devices
[    18.618] (==) Max clients allowed: 256, resource mask: 0x1fffff
[    18.632] (**) FontPath set to:
	/nix/store/kdyxsfdba0ry7x46hg3afxamcncdy6vs-terminus-font-4.49.1/share/fonts/terminus,
	/nix/store/3y20irna1y81i17mz3zlkgjhwycq4s0w-unifont-14.0.01/share/fonts,
	/nix/store/94qnszh9hvlc6agfx7jvr95fa8kshmc1-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
	/nix/store/a3vzwby9grgddmcg69c162sb7n0jvvqd-font-misc-misc-1.1.2/lib/X11/fonts/misc,
	/nix/store/3a2hi1y4jxa1hlaykmmvkfcma3m2g4w4-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
	/nix/store/mf0510g44pgh34y71vsv81kd5h6dwk17-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
	/nix/store/jsi9cb8zpckffw575r7afcp44inr7vqp-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
	/nix/store/xal8chx3f86wg1hzwx6srnl209mp6174-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
	/nix/store/xk3zvgp430jl72fjh42gbrzrs6760sd4-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
[    18.637] (**) ModulePath set to "/nix/store/906n0hc59fgbdqzk7jn4cv2famgi9v8g-xf86-video-amdgpu-21.0.0/lib/xorg/modules/drivers,/nix/store/9kh92q556b63sk7v9jm7gmxmqnr6vydv-xf86-video-ati-19.1.0/lib/xorg/modules/drivers,/nix/store/s2rwkjixn58nfmdfjdnkp0ywyw1b4c3r-xf86-video-nouveau-1.0.17/lib/xorg/modules/drivers,/nix/store/gws9616wc1byryr1nw9y7zxfqzxi8kr7-xf86-video-fbdev-0.5.0/lib/xorg/modules/drivers,/nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules,/nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/drivers,/nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/extensions,/nix/store/bch6qzy7dykrli4kawl6c3mix7wyrskn-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/kwbzj1pylmz0d41h4m7b9lgjvfp3g4fn-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
[    18.640] (II) The server relies on udev to provide the list of input devices.
	If no devices become available, reconfigure udev or disable AutoAddDevices.
[    18.641] (II) Loader magic: 0x62dd40
[    18.642] (II) Module ABI versions:
[    18.643] 	X.Org ANSI C Emulation: 0.4
[    18.645] 	X.Org Video Driver: 24.1
[    18.646] 	X.Org XInput driver : 24.1
[    18.647] 	X.Org Server Extension : 10.0
[    18.650] (++) using VT number 1

[    18.651] (II) systemd-logind: took control of session /org/freedesktop/login1/session/_31
[    18.651] (II) xfree86: Adding drm device (/dev/dri/card1)
[    18.651] (II) systemd-logind: got fd for /dev/dri/card1 226:1 fd 13 paused 0
[    18.652] (II) xfree86: Adding drm device (/dev/dri/card0)
[    19.111] (II) systemd-logind: got fd for /dev/dri/card0 226:0 fd 14 paused 0
[    19.112] (--) PCI:*(0@0:2:0) 8086:9b41:103c:865b rev 2, Mem @ 0xb1000000/16777216, 0xc0000000/268435456, I/O @ 0x00005000/64, BIOS @ 0x????????/131072
[    19.112] (--) PCI: (1@0:0:0) 1002:6900:103c:865b rev 195, Mem @ 0xa0000000/268435456, 0xb0000000/2097152, 0xb2300000/262144, I/O @ 0x00004000/256, BIOS @ 0x????????/131072
[    19.112] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[    19.112] (II) "glx" will be loaded by default.
[    19.112] (II) LoadModule: "glx"
[    19.115] (II) Loading /nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/extensions/libglx.so
[    19.116] (II) Module glx: vendor="X.Org Foundation"
[    19.116] 	compiled for 1.20.13, module version = 1.0.0
[    19.116] 	ABI class: X.Org Server Extension, version 10.0
[    19.116] (II) LoadModule: "amdgpu"
[    19.116] (II) Loading /nix/store/906n0hc59fgbdqzk7jn4cv2famgi9v8g-xf86-video-amdgpu-21.0.0/lib/xorg/modules/drivers/amdgpu_drv.so
[    19.119] (II) Module amdgpu: vendor="X.Org Foundation"
[    19.119] 	compiled for 1.20.13, module version = 21.0.0
[    19.119] 	Module class: X.Org Video Driver
[    19.119] 	ABI class: X.Org Video Driver, version 24.1
[    19.119] (II) LoadModule: "ati"
[    19.119] (II) Loading /nix/store/9kh92q556b63sk7v9jm7gmxmqnr6vydv-xf86-video-ati-19.1.0/lib/xorg/modules/drivers/ati_drv.so
[    19.120] (II) Module ati: vendor="X.Org Foundation"
[    19.120] 	compiled for 1.20.13, module version = 19.1.0
[    19.120] 	Module class: X.Org Video Driver
[    19.120] 	ABI class: X.Org Video Driver, version 24.1
[    19.120] (II) LoadModule: "nouveau"
[    19.120] (II) Loading /nix/store/s2rwkjixn58nfmdfjdnkp0ywyw1b4c3r-xf86-video-nouveau-1.0.17/lib/xorg/modules/drivers/nouveau_drv.so
[    19.121] (II) Module nouveau: vendor="X.Org Foundation"
[    19.121] 	compiled for 1.20.13, module version = 1.0.17
[    19.121] 	Module class: X.Org Video Driver
[    19.121] 	ABI class: X.Org Video Driver, version 24.1
[    19.121] (II) LoadModule: "modesetting"
[    19.122] (II) Loading /nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/drivers/modesetting_drv.so
[    19.122] (II) Module modesetting: vendor="X.Org Foundation"
[    19.122] 	compiled for 1.20.13, module version = 1.20.13
[    19.122] 	Module class: X.Org Video Driver
[    19.122] 	ABI class: X.Org Video Driver, version 24.1
[    19.122] (II) LoadModule: "fbdev"
[    19.122] (II) Loading /nix/store/gws9616wc1byryr1nw9y7zxfqzxi8kr7-xf86-video-fbdev-0.5.0/lib/xorg/modules/drivers/fbdev_drv.so
[    19.123] (II) Module fbdev: vendor="X.Org Foundation"
[    19.123] 	compiled for 1.20.13, module version = 0.5.0
[    19.123] 	Module class: X.Org Video Driver
[    19.123] 	ABI class: X.Org Video Driver, version 24.1
[    19.123] (II) AMDGPU: Driver for AMD Radeon:
	All GPUs supported by the amdgpu kernel driver
[    19.123] (II) NOUVEAU driver
[    19.123] (II) NOUVEAU driver for NVIDIA chipset families :
[    19.123] 	RIVA TNT            (NV04)
[    19.123] 	RIVA TNT2           (NV05)
[    19.123] 	GeForce 256         (NV10)
[    19.123] 	GeForce 2           (NV11, NV15)
[    19.123] 	GeForce 4MX         (NV17, NV18)
[    19.123] 	GeForce 3           (NV20)
[    19.123] 	GeForce 4Ti         (NV25, NV28)
[    19.123] 	GeForce FX          (NV3x)
[    19.123] 	GeForce 6           (NV4x)
[    19.123] 	GeForce 7           (G7x)
[    19.123] 	GeForce 8           (G8x)
[    19.123] 	GeForce 9           (G9x)
[    19.123] 	GeForce GTX 2xx/3xx (GT2xx)
[    19.123] 	GeForce GTX 4xx/5xx (GFxxx)
[    19.123] 	GeForce GTX 6xx/7xx (GKxxx)
[    19.123] 	GeForce GTX 9xx     (GMxxx)
[    19.123] 	GeForce GTX 10xx    (GPxxx)
[    19.123] (II) modesetting: Driver for Modesetting Kernel Drivers: kms
[    19.123] (II) FBDEV: driver for framebuffer: fbdev
[    19.123] (II) modeset(0): using drv /dev/dri/card1
[    19.123] (WW) Falling back to old probe method for fbdev
[    19.123] (II) Loading sub module "fbdevhw"
[    19.123] (II) LoadModule: "fbdevhw"
[    19.123] (II) Loading /nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/libfbdevhw.so
[    19.123] (II) Module fbdevhw: vendor="X.Org Foundation"
[    19.123] 	compiled for 1.20.13, module version = 0.0.2
[    19.123] 	ABI class: X.Org Video Driver, version 24.1
[    19.124] (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
[    19.124] (II) modeset(0): Creating default Display subsection in Screen section
	"Screen-modesetting[0]" for depth/fbbpp 24/32
[    19.124] (==) modeset(0): Depth 24, (==) framebuffer bpp 32
[    19.124] (==) modeset(0): RGB weight 888
[    19.124] (==) modeset(0): Default visual is TrueColor
[    19.124] (II) Loading sub module "glamoregl"
[    19.124] (II) LoadModule: "glamoregl"
[    19.125] (II) Loading /nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/libglamoregl.so
[    19.127] (II) Module glamoregl: vendor="X.Org Foundation"
[    19.127] 	compiled for 1.20.13, module version = 1.0.1
[    19.127] 	ABI class: X.Org ANSI C Emulation, version 0.4
[    19.296] (II) modeset(0): glamor X acceleration enabled on Mesa Intel(R) UHD Graphics (CML GT2)
[    19.296] (II) modeset(0): glamor initialized
[    19.296] (II) modeset(0): Output eDP-1 has no monitor section
[    19.307] (II) modeset(0): Output HDMI-1 has no monitor section
[    19.307] (II) modeset(0): EDID for output eDP-1
[    19.307] (II) modeset(0): Manufacturer: AUO  Model: 109d  Serial#: 0
[    19.307] (II) modeset(0): Year: 2015  Week: 1
[    19.307] (II) modeset(0): EDID Version: 1.4
[    19.307] (II) modeset(0): Digital Display Input
[    19.307] (II) modeset(0): 6 bits per channel
[    19.307] (II) modeset(0): Digital interface is DisplayPort
[    19.307] (II) modeset(0): Max Image Size [cm]: horiz.: 38  vert.: 21
[    19.307] (II) modeset(0): Gamma: 2.20
[    19.307] (II) modeset(0): No DPMS capabilities specified
[    19.307] (II) modeset(0): Supported color encodings: RGB 4:4:4
[    19.307] (II) modeset(0): First detailed timing is preferred mode
[    19.307] (II) modeset(0): Preferred mode is native pixel format and refresh rate
[    19.307] (II) modeset(0): redX: 0.640 redY: 0.334   greenX: 0.308 greenY: 0.605
[    19.307] (II) modeset(0): blueX: 0.148 blueY: 0.059   whiteX: 0.313 whiteY: 0.329
[    19.307] (II) modeset(0): Manufacturer's mask: 0
[    19.307] (II) modeset(0): Supported detailed timing:
[    19.307] (II) modeset(0): clock: 141.0 MHz   Image Size:  381 x 214 mm
[    19.307] (II) modeset(0): h_active: 1920  h_sync: 1936  h_sync_end 1952 h_blank_end 2104 h_border: 0
[    19.307] (II) modeset(0): v_active: 1080  v_sync: 1083  v_sync_end 1097 v_blanking: 1116 v_border: 0
[    19.307] (II) modeset(0): Supported detailed timing:
[    19.307] (II) modeset(0): clock: 94.0 MHz   Image Size:  381 x 214 mm
[    19.307] (II) modeset(0): h_active: 1920  h_sync: 1936  h_sync_end 1952 h_blank_end 2104 h_border: 0
[    19.307] (II) modeset(0): v_active: 1080  v_sync: 1083  v_sync_end 1097 v_blanking: 1116 v_border: 0
[    19.307] (II) modeset(0): Unknown vendor-specific block 2
[    19.307] (II) modeset(0): EDID (in hex):
[    19.307] (II) modeset(0): 	00ffffffffffff0006af9d1000000000
[    19.307] (II) modeset(0): 	011901049526157802ec05a3554e9b26
[    19.307] (II) modeset(0): 	0f505400000001010101010101010101
[    19.307] (II) modeset(0): 	010101010101143780b8703824401010
[    19.307] (II) modeset(0): 	3e007dd610000018b82480b870382440
[    19.307] (II) modeset(0): 	10103e007dd610000018000000000000
[    19.307] (II) modeset(0): 	00000000000000000000000000000002
[    19.307] (II) modeset(0): 	001036ff0f3c961615369620202000a0
[    19.307] (II) modeset(0): Printing probed modes for output eDP-1
[    19.307] (II) modeset(0): Modeline "1920x1080"x60.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    19.307] (II) modeset(0): Modeline "1920x1080"x120.0  356.38  1920 2080 2288 2656  1080 1081 1084 1118 doublescan -hsync +vsync (134.2 kHz d)
[    19.307] (II) modeset(0): Modeline "1920x1080"x119.9  266.50  1920 1944 1960 2000  1080 1081 1084 1111 doublescan +hsync -vsync (133.2 kHz d)
[    19.307] (II) modeset(0): Modeline "1920x1080"x60.0  173.00  1920 2048 2248 2576  1080 1083 1088 1120 -hsync +vsync (67.2 kHz d)
[    19.307] (II) modeset(0): Modeline "1920x1080"x59.9  138.50  1920 1968 2000 2080  1080 1083 1088 1111 +hsync -vsync (66.6 kHz d)
[    19.307] (II) modeset(0): Modeline "1920x1080"x40.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    19.307] (II) modeset(0): Modeline "1680x1050"x60.0  146.25  1680 1784 1960 2240  1050 1053 1059 1089 -hsync +vsync (65.3 kHz d)
[    19.307] (II) modeset(0): Modeline "1680x1050"x59.9  119.00  1680 1728 1760 1840  1050 1053 1059 1080 +hsync -vsync (64.7 kHz d)
[    19.307] (II) modeset(0): Modeline "1400x1050"x60.0  122.00  1400 1488 1640 1880  1050 1052 1064 1082 +hsync +vsync (64.9 kHz d)
[    19.307] (II) modeset(0): Modeline "1600x900"x120.0  246.00  1600 1728 1900 2200  900 901 904 932 doublescan -hsync +vsync (111.8 kHz d)
[    19.307] (II) modeset(0): Modeline "1600x900"x119.9  186.50  1600 1624 1640 1680  900 901 904 926 doublescan +hsync -vsync (111.0 kHz d)
[    19.307] (II) modeset(0): Modeline "1600x900"x59.9  118.25  1600 1696 1856 2112  900 903 908 934 -hsync +vsync (56.0 kHz d)
[    19.307] (II) modeset(0): Modeline "1600x900"x59.8   97.50  1600 1648 1680 1760  900 903 908 926 +hsync -vsync (55.4 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x1024"x60.0  108.00  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (64.0 kHz d)
[    19.307] (II) modeset(0): Modeline "1400x900"x60.0  103.50  1400 1480 1624 1848  900 903 913 934 -hsync +vsync (56.0 kHz d)
[    19.307] (II) modeset(0): Modeline "1400x900"x59.9   86.50  1400 1448 1480 1560  900 903 913 926 +hsync -vsync (55.4 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x960"x60.0  108.00  1280 1376 1488 1800  960 961 964 1000 +hsync +vsync (60.0 kHz d)
[    19.307] (II) modeset(0): Modeline "1440x810"x120.0  198.12  1440 1548 1704 1968  810 811 814 839 doublescan -hsync +vsync (100.7 kHz d)
[    19.307] (II) modeset(0): Modeline "1440x810"x119.9  151.88  1440 1464 1480 1520  810 811 814 833 doublescan +hsync -vsync (99.9 kHz d)
[    19.307] (II) modeset(0): Modeline "1368x768"x59.9   85.25  1368 1440 1576 1784  768 771 781 798 -hsync +vsync (47.8 kHz d)
[    19.307] (II) modeset(0): Modeline "1368x768"x59.9   72.25  1368 1416 1448 1528  768 771 781 790 +hsync -vsync (47.3 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x800"x120.0  174.25  1280 1380 1516 1752  800 801 804 829 doublescan -hsync +vsync (99.5 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x800"x119.9  134.25  1280 1304 1320 1360  800 801 804 823 doublescan +hsync -vsync (98.7 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x800"x59.8   83.50  1280 1352 1480 1680  800 803 809 831 -hsync +vsync (49.7 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x800"x59.9   71.00  1280 1328 1360 1440  800 803 809 823 +hsync -vsync (49.3 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x720"x120.0  156.12  1280 1376 1512 1744  720 721 724 746 doublescan -hsync +vsync (89.5 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x720"x120.0  120.75  1280 1304 1320 1360  720 721 724 740 doublescan +hsync -vsync (88.8 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x720"x59.9   74.50  1280 1344 1472 1664  720 723 728 748 -hsync +vsync (44.8 kHz d)
[    19.307] (II) modeset(0): Modeline "1280x720"x59.7   63.75  1280 1328 1360 1440  720 723 728 741 +hsync -vsync (44.3 kHz d)
[    19.307] (II) modeset(0): Modeline "1024x768"x120.1  133.47  1024 1100 1212 1400  768 768 770 794 doublescan -hsync +vsync (95.3 kHz d)
[    19.308] (II) modeset(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz d)
[    19.308] (II) modeset(0): Modeline "960x720"x120.0  117.00  960 1024 1128 1300  720 720 722 750 doublescan -hsync +vsync (90.0 kHz d)
[    19.308] (II) modeset(0): Modeline "928x696"x120.1  109.15  928 976 1088 1264  696 696 698 719 doublescan -hsync +vsync (86.4 kHz d)
[    19.308] (II) modeset(0): Modeline "896x672"x120.0  102.40  896 960 1060 1224  672 672 674 697 doublescan -hsync +vsync (83.7 kHz d)
[    19.308] (II) modeset(0): Modeline "1024x576"x119.9   98.50  1024 1092 1200 1376  576 577 580 597 doublescan -hsync +vsync (71.6 kHz d)
[    19.308] (II) modeset(0): Modeline "1024x576"x119.9   78.38  1024 1048 1064 1104  576 577 580 592 doublescan +hsync -vsync (71.0 kHz d)
[    19.308] (II) modeset(0): Modeline "1024x576"x59.9   46.50  1024 1064 1160 1296  576 579 584 599 -hsync +vsync (35.9 kHz d)
[    19.308] (II) modeset(0): Modeline "1024x576"x59.8   42.00  1024 1072 1104 1184  576 579 584 593 +hsync -vsync (35.5 kHz d)
[    19.308] (II) modeset(0): Modeline "960x600"x119.9   96.62  960 1028 1128 1296  600 601 604 622 doublescan -hsync +vsync (74.6 kHz d)
[    19.308] (II) modeset(0): Modeline "960x600"x120.0   77.00  960 984 1000 1040  600 601 604 617 doublescan +hsync -vsync (74.0 kHz d)
[    19.308] (II) modeset(0): Modeline "960x540"x119.9   86.50  960 1024 1124 1288  540 541 544 560 doublescan -hsync +vsync (67.2 kHz d)
[    19.308] (II) modeset(0): Modeline "960x540"x120.0   69.25  960 984 1000 1040  540 541 544 555 doublescan +hsync -vsync (66.6 kHz d)
[    19.308] (II) modeset(0): Modeline "960x540"x59.6   40.75  960 992 1088 1216  540 543 548 562 -hsync +vsync (33.5 kHz d)
[    19.308] (II) modeset(0): Modeline "960x540"x59.8   37.25  960 1008 1040 1120  540 543 548 556 +hsync -vsync (33.3 kHz d)
[    19.308] (II) modeset(0): Modeline "800x600"x120.0   81.00  800 832 928 1080  600 600 602 625 doublescan +hsync +vsync (75.0 kHz d)
[    19.308] (II) modeset(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz d)
[    19.308] (II) modeset(0): Modeline "800x600"x56.2   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
[    19.308] (II) modeset(0): Modeline "840x525"x120.0   73.12  840 892 980 1120  525 526 529 544 doublescan -hsync +vsync (65.3 kHz d)
[    19.308] (II) modeset(0): Modeline "840x525"x119.8   59.50  840 864 880 920  525 526 529 540 doublescan +hsync -vsync (64.7 kHz d)
[    19.308] (II) modeset(0): Modeline "864x486"x59.9   32.50  864 888 968 1072  486 489 494 506 -hsync +vsync (30.3 kHz d)
[    19.308] (II) modeset(0): Modeline "864x486"x59.6   30.50  864 912 944 1024  486 489 494 500 +hsync -vsync (29.8 kHz d)
[    19.308] (II) modeset(0): Modeline "700x525"x120.0   61.00  700 744 820 940  525 526 532 541 doublescan +hsync +vsync (64.9 kHz d)
[    19.308] (II) modeset(0): Modeline "800x450"x119.9   59.12  800 848 928 1056  450 451 454 467 doublescan -hsync +vsync (56.0 kHz d)
[    19.308] (II) modeset(0): Modeline "800x450"x119.6   48.75  800 824 840 880  450 451 454 463 doublescan +hsync -vsync (55.4 kHz d)
[    19.308] (II) modeset(0): Modeline "640x512"x120.0   54.00  640 664 720 844  512 512 514 533 doublescan +hsync +vsync (64.0 kHz d)
[    19.308] (II) modeset(0): Modeline "700x450"x119.9   51.75  700 740 812 924  450 451 456 467 doublescan -hsync +vsync (56.0 kHz d)
[    19.308] (II) modeset(0): Modeline "700x450"x119.8   43.25  700 724 740 780  450 451 456 463 doublescan +hsync -vsync (55.4 kHz d)
[    19.308] (II) modeset(0): Modeline "640x480"x120.0   54.00  640 688 744 900  480 480 482 500 doublescan +hsync +vsync (60.0 kHz d)
[    19.308] (II) modeset(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
[    19.308] (II) modeset(0): Modeline "720x405"x59.5   22.50  720 744 808 896  405 408 413 422 -hsync +vsync (25.1 kHz d)
[    19.308] (II) modeset(0): Modeline "720x405"x59.0   21.75  720 768 800 880  405 408 413 419 +hsync -vsync (24.7 kHz d)
[    19.308] (II) modeset(0): Modeline "684x384"x119.8   42.62  684 720 788 892  384 385 390 399 doublescan -hsync +vsync (47.8 kHz d)
[    19.308] (II) modeset(0): Modeline "684x384"x119.7   36.12  684 708 724 764  384 385 390 395 doublescan +hsync -vsync (47.3 kHz d)
[    19.308] (II) modeset(0): Modeline "640x400"x119.8   41.75  640 676 740 840  400 401 404 415 doublescan -hsync +vsync (49.7 kHz d)
[    19.308] (II) modeset(0): Modeline "640x400"x120.0   35.50  640 664 680 720  400 401 404 411 doublescan +hsync -vsync (49.3 kHz d)
[    19.308] (II) modeset(0): Modeline "640x360"x119.7   37.25  640 672 736 832  360 361 364 374 doublescan -hsync +vsync (44.8 kHz d)
[    19.308] (II) modeset(0): Modeline "640x360"x119.7   31.88  640 664 680 720  360 361 364 370 doublescan +hsync -vsync (44.3 kHz d)
[    19.308] (II) modeset(0): Modeline "640x360"x59.8   18.00  640 664 720 800  360 363 368 376 -hsync +vsync (22.5 kHz d)
[    19.308] (II) modeset(0): Modeline "640x360"x59.3   17.75  640 688 720 800  360 363 368 374 +hsync -vsync (22.2 kHz d)
[    19.308] (II) modeset(0): Modeline "512x384"x120.0   32.50  512 524 592 672  384 385 388 403 doublescan -hsync -vsync (48.4 kHz d)
[    19.308] (II) modeset(0): Modeline "512x288"x120.0   23.25  512 532 580 648  288 289 292 299 doublescan -hsync +vsync (35.9 kHz d)
[    19.308] (II) modeset(0): Modeline "512x288"x119.8   21.00  512 536 552 592  288 289 292 296 doublescan +hsync -vsync (35.5 kHz d)
[    19.308] (II) modeset(0): Modeline "480x270"x119.3   20.38  480 496 544 608  270 271 274 281 doublescan -hsync +vsync (33.5 kHz d)
[    19.308] (II) modeset(0): Modeline "480x270"x119.6   18.62  480 504 520 560  270 271 274 278 doublescan +hsync -vsync (33.3 kHz d)
[    19.308] (II) modeset(0): Modeline "400x300"x120.6   20.00  400 420 484 528  300 300 302 314 doublescan +hsync +vsync (37.9 kHz d)
[    19.308] (II) modeset(0): Modeline "400x300"x112.7   18.00  400 412 448 512  300 300 301 312 doublescan +hsync +vsync (35.2 kHz d)
[    19.308] (II) modeset(0): Modeline "432x243"x119.8   16.25  432 444 484 536  243 244 247 253 doublescan -hsync +vsync (30.3 kHz d)
[    19.308] (II) modeset(0): Modeline "432x243"x119.1   15.25  432 456 472 512  243 244 247 250 doublescan +hsync -vsync (29.8 kHz d)
[    19.308] (II) modeset(0): Modeline "320x240"x120.1   12.59  320 328 376 400  240 245 246 262 doublescan -hsync -vsync (31.5 kHz d)
[    19.308] (II) modeset(0): Modeline "360x202"x119.0   11.25  360 372 404 448  202 204 206 211 doublescan -hsync +vsync (25.1 kHz d)
[    19.308] (II) modeset(0): Modeline "360x202"x118.3   10.88  360 384 400 440  202 204 206 209 doublescan +hsync -vsync (24.7 kHz d)
[    19.308] (II) modeset(0): Modeline "320x180"x119.7    9.00  320 332 360 400  180 181 184 188 doublescan -hsync +vsync (22.5 kHz d)
[    19.308] (II) modeset(0): Modeline "320x180"x118.6    8.88  320 344 360 400  180 181 184 187 doublescan +hsync -vsync (22.2 kHz d)
[    19.317] (II) modeset(0): EDID for output HDMI-1
[    19.317] (II) modeset(0): Output eDP-1 connected
[    19.317] (II) modeset(0): Output HDMI-1 disconnected
[    19.317] (II) modeset(0): Using exact sizes for initial modes
[    19.317] (II) modeset(0): Output eDP-1 using initial mode 1920x1080 +0+0
[    19.317] (==) modeset(0): Using gamma correction (1.0, 1.0, 1.0)
[    19.317] (++) modeset(0): DPI set to (127, 127)
[    19.317] (II) Loading sub module "fb"
[    19.317] (II) LoadModule: "fb"
[    19.317] (II) Loading /nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/libfb.so
[    19.318] (II) Module fb: vendor="X.Org Foundation"
[    19.318] 	compiled for 1.20.13, module version = 1.0.0
[    19.318] 	ABI class: X.Org ANSI C Emulation, version 0.4
[    19.318] (==) AMDGPU(G0): Depth 24, (--) framebuffer bpp 32
[    19.318] (II) AMDGPU(G0): Pixel depth = 24 bits stored in 4 bytes (32 bpp pixmaps)
[    19.318] (==) AMDGPU(G0): Default visual is TrueColor
[    19.318] (==) AMDGPU(G0): RGB weight 888
[    19.318] (II) AMDGPU(G0): Using 8 bits per RGB (8 bit DAC)
[    19.318] (--) AMDGPU(G0): Chipset: "Unknown AMD Radeon GPU" (ChipID = 0x6900)
[    19.318] (II) Loading sub module "fb"
[    19.318] (II) LoadModule: "fb"
[    19.318] (II) Loading /nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/libfb.so
[    19.318] (II) Module fb: vendor="X.Org Foundation"
[    19.318] 	compiled for 1.20.13, module version = 1.0.0
[    19.318] 	ABI class: X.Org ANSI C Emulation, version 0.4
[    19.318] (II) Loading sub module "dri2"
[    19.318] (II) LoadModule: "dri2"
[    19.318] (II) Module "dri2" already built-in
[    19.327] (II) Loading sub module "glamoregl"
[    19.327] (II) LoadModule: "glamoregl"
[    19.327] (II) Loading /nix/store/msxfdnd321k6mgwy8y0czh3s8mnmna23-xorg-server-1.20.13/lib/xorg/modules/libglamoregl.so
[    19.327] (II) Module glamoregl: vendor="X.Org Foundation"
[    19.327] 	compiled for 1.20.13, module version = 1.0.1
[    19.327] 	ABI class: X.Org ANSI C Emulation, version 0.4
[    19.331] (II) AMDGPU(G0): glamor X acceleration enabled on AMD ICELAND (DRM 3.40.0, 5.10.89, LLVM 13.0.0)
[    19.331] (II) AMDGPU(G0): glamor detected, initialising EGL layer.
[    19.331] (==) AMDGPU(G0): TearFree property default: auto
[    19.331] (II) AMDGPU(G0): mem size init: gart size :bfc76000 vram size: s:7faac000 visible:feac000
[    19.331] (++) AMDGPU(G0): DPI set to (127, 127)
[    19.331] (==) AMDGPU(G0): Using gamma correction (1.0, 1.0, 1.0)
[    19.331] (II) Loading sub module "ramdac"
[    19.331] (II) LoadModule: "ramdac"
[    19.331] (II) Module "ramdac" already built-in
[    19.331] (II) UnloadModule: "nouveau"
[    19.331] (II) Unloading nouveau
[    19.331] (II) UnloadModule: "fbdev"
[    19.331] (II) Unloading fbdev
[    19.331] (II) UnloadSubModule: "fbdevhw"
[    19.331] (II) Unloading fbdevhw
[    19.348] (==) modeset(0): Backing store enabled
[    19.348] (==) modeset(0): Silken mouse enabled
[    19.420] (II) modeset(0): Initializing kms color map for depth 24, 8 bpc.
[    19.420] (==) modeset(0): DPMS enabled
[    19.420] (II) modeset(0): [DRI2] Setup complete
[    19.420] (II) modeset(0): [DRI2]   DRI driver: iris
[    19.420] (II) modeset(0): [DRI2]   VDPAU driver: va_gl
[    19.420] (II) AMDGPU(G0): [DRI2] Setup complete
[    19.420] (II) AMDGPU(G0): [DRI2]   DRI driver: radeonsi
[    19.420] (II) AMDGPU(G0): [DRI2]   VDPAU driver: radeonsi
[    19.420] (II) AMDGPU(G0): Front buffer pitch: 4096 bytes
[    19.420] (==) AMDGPU(G0): Backing store enabled
[    19.420] (II) AMDGPU(G0): Direct rendering enabled
[    19.425] (II) AMDGPU(G0): Use GLAMOR acceleration.
[    19.425] (II) AMDGPU(G0): Acceleration enabled
[    19.425] (==) AMDGPU(G0): DPMS enabled
[    19.425] (==) AMDGPU(G0): Silken mouse enabled
[    19.425] (II) Initializing extension Generic Event Extension
[    19.425] (II) Initializing extension SHAPE
[    19.425] (II) Initializing extension MIT-SHM
[    19.425] (II) Initializing extension XInputExtension
[    19.426] (II) Initializing extension XTEST
[    19.426] (II) Initializing extension BIG-REQUESTS
[    19.426] (II) Initializing extension SYNC
[    19.426] (II) Initializing extension XKEYBOARD
[    19.426] (II) Initializing extension XC-MISC
[    19.426] (II) Initializing extension SECURITY
[    19.427] (II) Initializing extension XFIXES
[    19.427] (II) Initializing extension RENDER
[    19.427] (II) Initializing extension RANDR
[    19.427] (II) Initializing extension COMPOSITE
[    19.427] (II) Initializing extension DAMAGE
[    19.427] (II) Initializing extension MIT-SCREEN-SAVER
[    19.427] (II) Initializing extension DOUBLE-BUFFER
[    19.427] (II) Initializing extension RECORD
[    19.427] (II) Initializing extension DPMS
[    19.428] (II) Initializing extension Present
[    19.428] (II) Initializing extension DRI3
[    19.428] (II) Initializing extension X-Resource
[    19.428] (II) Initializing extension XVideo
[    19.428] (II) Initializing extension XVideo-MotionCompensation
[    19.428] (II) Initializing extension GLX
[    19.436] (II) AIGLX: Loaded and initialized iris
[    19.436] (II) GLX: Initialized DRI2 GL provider for screen 0
[    19.436] (II) Initializing extension XFree86-VidModeExtension
[    19.436] (II) Initializing extension XFree86-DGA
[    19.437] (II) Initializing extension XFree86-DRI
[    19.437] (II) Initializing extension DRI2
[    19.438] (II) modeset(0): Damage tracking initialized
[    19.438] (II) modeset(0): Setting screen physical size to 384 x 216
[    19.487] (II) config/udev: Adding input device Power Button (/dev/input/event8)
[    19.487] (**) Power Button: Applying InputClass "Keyboard catchall"
[    19.487] (**) Power Button: Applying InputClass "evdev keyboard catchall"
[    19.487] (**) Power Button: Applying InputClass "libinput keyboard catchall"
[    19.487] (II) LoadModule: "libinput"
[    19.488] (II) Loading /nix/store/kwbzj1pylmz0d41h4m7b9lgjvfp3g4fn-xf86-input-libinput-1.2.0/lib/xorg/modules/input/libinput_drv.so
[    19.492] (II) Module libinput: vendor="X.Org Foundation"
[    19.492] 	compiled for 1.20.13, module version = 1.2.0
[    19.492] 	Module class: X.Org XInput Driver
[    19.492] 	ABI class: X.Org XInput driver, version 24.1
[    19.492] (II) Using input driver 'libinput' for 'Power Button'
[    19.492] (II) systemd-logind: got fd for /dev/input/event8 13:72 fd 34 paused 0
[    19.492] (**) Power Button: always reports core events
[    19.492] (**) Option "Device" "/dev/input/event8"
[    19.492] (**) Option "_source" "server/udev"
[    19.497] (II) event8  - Power Button: is tagged by udev as: Keyboard
[    19.497] (II) event8  - Power Button: device is a keyboard
[    19.497] (II) event8  - Power Button: device removed
[    19.497] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXPWRBN:00/input/input10/event8"
[    19.497] (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 6)
[    19.497] (**) Option "xkb_model" "pc104"
[    19.497] (**) Option "xkb_layout" "fi"
[    19.497] (WW) Option "xkb_variant" requires a string value
[    19.497] (**) Option "xkb_options" "eurosign:e"
[    19.509] (II) event8  - Power Button: is tagged by udev as: Keyboard
[    19.509] (II) event8  - Power Button: device is a keyboard
[    19.510] (II) config/udev: Adding input device Video Bus (/dev/input/event10)
[    19.510] (**) Video Bus: Applying InputClass "Keyboard catchall"
[    19.510] (**) Video Bus: Applying InputClass "evdev keyboard catchall"
[    19.510] (**) Video Bus: Applying InputClass "libinput keyboard catchall"
[    19.510] (II) Using input driver 'libinput' for 'Video Bus'
[    19.510] (II) systemd-logind: got fd for /dev/input/event10 13:74 fd 37 paused 0
[    19.510] (**) Video Bus: always reports core events
[    19.510] (**) Option "Device" "/dev/input/event10"
[    19.510] (**) Option "_source" "server/udev"
[    19.511] (II) event10 - Video Bus: is tagged by udev as: Keyboard
[    19.511] (II) event10 - Video Bus: device is a keyboard
[    19.511] (II) event10 - Video Bus: device removed
[    19.511] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/LNXVIDEO:00/input/input13/event10"
[    19.511] (II) XINPUT: Adding extended input device "Video Bus" (type: KEYBOARD, id 7)
[    19.511] (**) Option "xkb_model" "pc104"
[    19.511] (**) Option "xkb_layout" "fi"
[    19.511] (WW) Option "xkb_variant" requires a string value
[    19.511] (**) Option "xkb_options" "eurosign:e"
[    19.511] (II) event10 - Video Bus: is tagged by udev as: Keyboard
[    19.511] (II) event10 - Video Bus: device is a keyboard
[    19.512] (II) config/udev: Adding input device Power Button (/dev/input/event7)
[    19.512] (**) Power Button: Applying InputClass "Keyboard catchall"
[    19.512] (**) Power Button: Applying InputClass "evdev keyboard catchall"
[    19.512] (**) Power Button: Applying InputClass "libinput keyboard catchall"
[    19.512] (II) Using input driver 'libinput' for 'Power Button'
[    19.512] (II) systemd-logind: got fd for /dev/input/event7 13:71 fd 38 paused 0
[    19.512] (**) Power Button: always reports core events
[    19.512] (**) Option "Device" "/dev/input/event7"
[    19.512] (**) Option "_source" "server/udev"
[    19.512] (II) event7  - Power Button: is tagged by udev as: Keyboard
[    19.512] (II) event7  - Power Button: device is a keyboard
[    19.512] (II) event7  - Power Button: device removed
[    19.512] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0C:00/input/input9/event7"
[    19.512] (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 8)
[    19.512] (**) Option "xkb_model" "pc104"
[    19.512] (**) Option "xkb_layout" "fi"
[    19.512] (WW) Option "xkb_variant" requires a string value
[    19.512] (**) Option "xkb_options" "eurosign:e"
[    19.513] (II) event7  - Power Button: is tagged by udev as: Keyboard
[    19.513] (II) event7  - Power Button: device is a keyboard
[    19.513] (II) config/udev: Adding input device Lid Switch (/dev/input/event6)
[    19.513] (II) No input driver specified, ignoring this device.
[    19.513] (II) This device may have been added with another device file.
[    19.514] (II) config/udev: Adding input device Compx 2.4G Receiver (/dev/input/event1)
[    19.514] (**) Compx 2.4G Receiver: Applying InputClass "Keyboard catchall"
[    19.514] (**) Compx 2.4G Receiver: Applying InputClass "evdev keyboard catchall"
[    19.514] (**) Compx 2.4G Receiver: Applying InputClass "libinput keyboard catchall"
[    19.514] (II) Using input driver 'libinput' for 'Compx 2.4G Receiver'
[    19.514] (II) systemd-logind: got fd for /dev/input/event1 13:65 fd 39 paused 0
[    19.514] (**) Compx 2.4G Receiver: always reports core events
[    19.514] (**) Option "Device" "/dev/input/event1"
[    19.514] (**) Option "_source" "server/udev"
[    19.515] (II) event1  - Compx 2.4G Receiver: is tagged by udev as: Keyboard
[    19.515] (II) event1  - Compx 2.4G Receiver: device is a keyboard
[    19.515] (II) event1  - Compx 2.4G Receiver: device removed
[    19.515] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-3/1-3:1.0/0003:25A7:FA61.0001/input/input2/event1"
[    19.515] (II) XINPUT: Adding extended input device "Compx 2.4G Receiver" (type: KEYBOARD, id 9)
[    19.515] (**) Option "xkb_model" "pc104"
[    19.515] (**) Option "xkb_layout" "fi"
[    19.515] (WW) Option "xkb_variant" requires a string value
[    19.515] (**) Option "xkb_options" "eurosign:e"
[    19.516] (II) event1  - Compx 2.4G Receiver: is tagged by udev as: Keyboard
[    19.516] (II) event1  - Compx 2.4G Receiver: device is a keyboard
[    19.516] (II) config/udev: Adding input device Compx 2.4G Receiver Mouse (/dev/input/event2)
[    19.516] (**) Compx 2.4G Receiver Mouse: Applying InputClass "evdev pointer catchall"
[    19.516] (**) Compx 2.4G Receiver Mouse: Applying InputClass "libinput pointer catchall"
[    19.516] (**) Compx 2.4G Receiver Mouse: Applying InputClass "libinput mouse configuration"
[    19.516] (II) Using input driver 'libinput' for 'Compx 2.4G Receiver Mouse'
[    19.517] (II) systemd-logind: got fd for /dev/input/event2 13:66 fd 40 paused 0
[    19.517] (**) Compx 2.4G Receiver Mouse: always reports core events
[    19.517] (**) Option "Device" "/dev/input/event2"
[    19.517] (**) Option "_source" "server/udev"
[    19.517] (II) event2  - Compx 2.4G Receiver Mouse: is tagged by udev as: Mouse
[    19.517] (II) event2  - Compx 2.4G Receiver Mouse: device is a pointer
[    19.517] (II) event2  - Compx 2.4G Receiver Mouse: device removed
[    19.517] (**) Option "AccelProfile" "adaptive"
[    19.517] (**) Option "NaturalScrolling" "off"
[    19.517] (**) Option "SendEventsMode" "enabled"
[    19.517] (**) Option "LeftHanded" "off"
[    19.517] (**) Option "ScrollMethod" "twofinger"
[    19.517] (**) Option "MiddleEmulation" "on"
[    19.517] (**) Option "HorizontalScrolling" "on"
[    19.517] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-3/1-3:1.1/0003:25A7:FA61.0002/input/input3/event2"
[    19.517] (II) XINPUT: Adding extended input device "Compx 2.4G Receiver Mouse" (type: MOUSE, id 10)
[    19.517] (EE) libinput: Compx 2.4G Receiver Mouse: Failed to set scroll to twofinger
[    19.517] (**) Option "AccelerationScheme" "none"
[    19.518] (**) Compx 2.4G Receiver Mouse: (accel) selected scheme none/0
[    19.518] (**) Compx 2.4G Receiver Mouse: (accel) acceleration factor: 2.000
[    19.518] (**) Compx 2.4G Receiver Mouse: (accel) acceleration threshold: 4
[    19.518] (II) event2  - Compx 2.4G Receiver Mouse: is tagged by udev as: Mouse
[    19.518] (II) event2  - Compx 2.4G Receiver Mouse: device is a pointer
[    19.518] (EE) libinput: Compx 2.4G Receiver Mouse: Failed to set scroll to twofinger
[    19.519] (II) config/udev: Adding input device Compx 2.4G Receiver Mouse (/dev/input/mouse0)
[    19.519] (II) No input driver specified, ignoring this device.
[    19.519] (II) This device may have been added with another device file.
[    19.519] (II) config/udev: Adding input device Compx 2.4G Receiver (/dev/input/event3)
[    19.519] (II) No input driver specified, ignoring this device.
[    19.519] (II) This device may have been added with another device file.
[    19.519] (II) config/udev: Adding input device Compx 2.4G Receiver Consumer Control (/dev/input/event4)
[    19.519] (**) Compx 2.4G Receiver Consumer Control: Applying InputClass "Keyboard catchall"
[    19.519] (**) Compx 2.4G Receiver Consumer Control: Applying InputClass "evdev keyboard catchall"
[    19.519] (**) Compx 2.4G Receiver Consumer Control: Applying InputClass "libinput keyboard catchall"
[    19.519] (II) Using input driver 'libinput' for 'Compx 2.4G Receiver Consumer Control'
[    19.520] (II) systemd-logind: got fd for /dev/input/event4 13:68 fd 41 paused 0
[    19.520] (**) Compx 2.4G Receiver Consumer Control: always reports core events
[    19.520] (**) Option "Device" "/dev/input/event4"
[    19.520] (**) Option "_source" "server/udev"
[    19.520] (II) event4  - Compx 2.4G Receiver Consumer Control: is tagged by udev as: Keyboard
[    19.520] (II) event4  - Compx 2.4G Receiver Consumer Control: device is a keyboard
[    19.520] (II) event4  - Compx 2.4G Receiver Consumer Control: device removed
[    19.520] (II) libinput: Compx 2.4G Receiver Consumer Control: needs a virtual subdevice
[    19.520] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-3/1-3:1.1/0003:25A7:FA61.0002/input/input5/event4"
[    19.520] (II) XINPUT: Adding extended input device "Compx 2.4G Receiver Consumer Control" (type: MOUSE, id 11)
[    19.520] (**) Option "AccelerationScheme" "none"
[    19.520] (**) Compx 2.4G Receiver Consumer Control: (accel) selected scheme none/0
[    19.520] (**) Compx 2.4G Receiver Consumer Control: (accel) acceleration factor: 2.000
[    19.520] (**) Compx 2.4G Receiver Consumer Control: (accel) acceleration threshold: 4
[    19.521] (II) event4  - Compx 2.4G Receiver Consumer Control: is tagged by udev as: Keyboard
[    19.521] (II) event4  - Compx 2.4G Receiver Consumer Control: device is a keyboard
[    19.522] (II) config/udev: Adding input device Compx 2.4G Receiver System Control (/dev/input/event5)
[    19.522] (**) Compx 2.4G Receiver System Control: Applying InputClass "Keyboard catchall"
[    19.522] (**) Compx 2.4G Receiver System Control: Applying InputClass "evdev keyboard catchall"
[    19.522] (**) Compx 2.4G Receiver System Control: Applying InputClass "libinput keyboard catchall"
[    19.522] (II) Using input driver 'libinput' for 'Compx 2.4G Receiver System Control'
[    19.522] (II) systemd-logind: got fd for /dev/input/event5 13:69 fd 42 paused 0
[    19.522] (**) Compx 2.4G Receiver System Control: always reports core events
[    19.522] (**) Option "Device" "/dev/input/event5"
[    19.522] (**) Option "_source" "server/udev"
[    19.523] (II) event5  - Compx 2.4G Receiver System Control: is tagged by udev as: Keyboard
[    19.523] (II) event5  - Compx 2.4G Receiver System Control: device is a keyboard
[    19.523] (II) event5  - Compx 2.4G Receiver System Control: device removed
[    19.523] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-3/1-3:1.1/0003:25A7:FA61.0002/input/input6/event5"
[    19.523] (II) XINPUT: Adding extended input device "Compx 2.4G Receiver System Control" (type: KEYBOARD, id 12)
[    19.523] (**) Option "xkb_model" "pc104"
[    19.523] (**) Option "xkb_layout" "fi"
[    19.523] (WW) Option "xkb_variant" requires a string value
[    19.523] (**) Option "xkb_options" "eurosign:e"
[    19.523] (II) event5  - Compx 2.4G Receiver System Control: is tagged by udev as: Keyboard
[    19.523] (II) event5  - Compx 2.4G Receiver System Control: device is a keyboard
[    19.524] (II) config/udev: Adding input device HP TrueVision HD Camera: HP Tru (/dev/input/event11)
[    19.524] (**) HP TrueVision HD Camera: HP Tru: Applying InputClass "Keyboard catchall"
[    19.524] (**) HP TrueVision HD Camera: HP Tru: Applying InputClass "evdev keyboard catchall"
[    19.524] (**) HP TrueVision HD Camera: HP Tru: Applying InputClass "libinput keyboard catchall"
[    19.524] (II) Using input driver 'libinput' for 'HP TrueVision HD Camera: HP Tru'
[    19.524] (II) systemd-logind: got fd for /dev/input/event11 13:75 fd 43 paused 0
[    19.524] (**) HP TrueVision HD Camera: HP Tru: always reports core events
[    19.524] (**) Option "Device" "/dev/input/event11"
[    19.524] (**) Option "_source" "server/udev"
[    19.525] (II) event11 - HP TrueVision HD Camera: HP Tru: is tagged by udev as: Keyboard
[    19.525] (II) event11 - HP TrueVision HD Camera: HP Tru: device is a keyboard
[    19.525] (II) event11 - HP TrueVision HD Camera: HP Tru: device removed
[    19.525] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-6/1-6:1.0/input/input14/event11"
[    19.525] (II) XINPUT: Adding extended input device "HP TrueVision HD Camera: HP Tru" (type: KEYBOARD, id 13)
[    19.525] (**) Option "xkb_model" "pc104"
[    19.525] (**) Option "xkb_layout" "fi"
[    19.525] (WW) Option "xkb_variant" requires a string value
[    19.525] (**) Option "xkb_options" "eurosign:e"
[    19.526] (II) event11 - HP TrueVision HD Camera: HP Tru: is tagged by udev as: Keyboard
[    19.526] (II) event11 - HP TrueVision HD Camera: HP Tru: device is a keyboard
[    19.526] (II) config/udev: Adding input device HDA Intel PCH Mic (/dev/input/event12)
[    19.526] (II) No input driver specified, ignoring this device.
[    19.526] (II) This device may have been added with another device file.
[    19.526] (II) config/udev: Adding input device HDA Intel PCH Headphone (/dev/input/event13)
[    19.526] (II) No input driver specified, ignoring this device.
[    19.526] (II) This device may have been added with another device file.
[    19.526] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=3 (/dev/input/event14)
[    19.526] (II) No input driver specified, ignoring this device.
[    19.526] (II) This device may have been added with another device file.
[    19.527] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=7 (/dev/input/event15)
[    19.527] (II) No input driver specified, ignoring this device.
[    19.527] (II) This device may have been added with another device file.
[    19.527] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=8 (/dev/input/event16)
[    19.527] (II) No input driver specified, ignoring this device.
[    19.527] (II) This device may have been added with another device file.
[    19.527] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=9 (/dev/input/event17)
[    19.527] (II) No input driver specified, ignoring this device.
[    19.527] (II) This device may have been added with another device file.
[    19.527] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=10 (/dev/input/event18)
[    19.527] (II) No input driver specified, ignoring this device.
[    19.527] (II) This device may have been added with another device file.
[    19.527] (II) config/udev: Adding input device AT Translated Set 2 keyboard (/dev/input/event0)
[    19.527] (**) AT Translated Set 2 keyboard: Applying InputClass "Keyboard catchall"
[    19.527] (**) AT Translated Set 2 keyboard: Applying InputClass "evdev keyboard catchall"
[    19.527] (**) AT Translated Set 2 keyboard: Applying InputClass "libinput keyboard catchall"
[    19.527] (II) Using input driver 'libinput' for 'AT Translated Set 2 keyboard'
[    19.528] (II) systemd-logind: got fd for /dev/input/event0 13:64 fd 44 paused 0
[    19.528] (**) AT Translated Set 2 keyboard: always reports core events
[    19.528] (**) Option "Device" "/dev/input/event0"
[    19.528] (**) Option "_source" "server/udev"
[    19.528] (II) event0  - AT Translated Set 2 keyboard: is tagged by udev as: Keyboard
[    19.528] (II) event0  - AT Translated Set 2 keyboard: device is a keyboard
[    19.529] (II) event0  - AT Translated Set 2 keyboard: device removed
[    19.529] (**) Option "config_info" "udev:/sys/devices/platform/i8042/serio0/input/input0/event0"
[    19.529] (II) XINPUT: Adding extended input device "AT Translated Set 2 keyboard" (type: KEYBOARD, id 14)
[    19.529] (**) Option "xkb_model" "pc104"
[    19.529] (**) Option "xkb_layout" "fi"
[    19.529] (WW) Option "xkb_variant" requires a string value
[    19.529] (**) Option "xkb_options" "eurosign:e"
[    19.529] (II) event0  - AT Translated Set 2 keyboard: is tagged by udev as: Keyboard
[    19.529] (II) event0  - AT Translated Set 2 keyboard: device is a keyboard
[    19.530] (II) config/udev: Adding input device ETPS/2 Elantech Touchpad (/dev/input/event20)
[    19.530] (**) ETPS/2 Elantech Touchpad: Applying InputClass "evdev touchpad catchall"
[    19.530] (**) ETPS/2 Elantech Touchpad: Applying InputClass "libinput touchpad catchall"
[    19.530] (**) ETPS/2 Elantech Touchpad: Applying InputClass "libinput touchpad configuration"
[    19.530] (II) Using input driver 'libinput' for 'ETPS/2 Elantech Touchpad'
[    19.530] (II) systemd-logind: got fd for /dev/input/event20 13:84 fd 45 paused 0
[    19.530] (**) ETPS/2 Elantech Touchpad: always reports core events
[    19.530] (**) Option "Device" "/dev/input/event20"
[    19.530] (**) Option "_source" "server/udev"
[    19.531] (II) event20 - ETPS/2 Elantech Touchpad: is tagged by udev as: Touchpad
[    19.531] (II) event20 - ETPS/2 Elantech Touchpad: device is a touchpad
[    19.531] (II) event20 - ETPS/2 Elantech Touchpad: device removed
[    19.531] (**) Option "Tapping" "on"
[    19.531] (**) Option "TappingDragLock" "on"
[    19.531] (**) Option "AccelSpeed" "0.3"
[    19.531] (**) Option "AccelProfile" "adaptive"
[    19.531] (**) Option "NaturalScrolling" "off"
[    19.531] (**) Option "SendEventsMode" "enabled"
[    19.531] (**) Option "LeftHanded" "off"
[    19.531] (**) Option "ScrollMethod" "twofinger"
[    19.531] (**) Option "DisableWhileTyping" "on"
[    19.531] (**) Option "HorizontalScrolling" "on"
[    19.531] (**) Option "config_info" "udev:/sys/devices/platform/i8042/serio1/input/input12/event20"
[    19.531] (II) XINPUT: Adding extended input device "ETPS/2 Elantech Touchpad" (type: TOUCHPAD, id 15)
[    19.532] (**) Option "AccelerationScheme" "none"
[    19.532] (**) ETPS/2 Elantech Touchpad: (accel) selected scheme none/0
[    19.532] (**) ETPS/2 Elantech Touchpad: (accel) acceleration factor: 2.000
[    19.532] (**) ETPS/2 Elantech Touchpad: (accel) acceleration threshold: 4
[    19.532] (II) event20 - ETPS/2 Elantech Touchpad: is tagged by udev as: Touchpad
[    19.533] (II) event20 - ETPS/2 Elantech Touchpad: device is a touchpad
[    19.533] (II) config/udev: Adding input device ETPS/2 Elantech Touchpad (/dev/input/mouse1)
[    19.533] (II) No input driver specified, ignoring this device.
[    19.533] (II) This device may have been added with another device file.
[    19.533] (II) config/udev: Adding input device HP Wireless hotkeys (/dev/input/event9)
[    19.533] (**) HP Wireless hotkeys: Applying InputClass "Keyboard catchall"
[    19.533] (**) HP Wireless hotkeys: Applying InputClass "evdev keyboard catchall"
[    19.533] (**) HP Wireless hotkeys: Applying InputClass "libinput keyboard catchall"
[    19.533] (II) Using input driver 'libinput' for 'HP Wireless hotkeys'
[    19.534] (II) systemd-logind: got fd for /dev/input/event9 13:73 fd 46 paused 0
[    19.534] (**) HP Wireless hotkeys: always reports core events
[    19.534] (**) Option "Device" "/dev/input/event9"
[    19.534] (**) Option "_source" "server/udev"
[    19.534] (II) event9  - HP Wireless hotkeys: is tagged by udev as: Keyboard
[    19.534] (II) event9  - HP Wireless hotkeys: device is a keyboard
[    19.534] (II) event9  - HP Wireless hotkeys: device removed
[    19.534] (**) Option "config_info" "udev:/sys/devices/virtual/input/input11/event9"
[    19.534] (II) XINPUT: Adding extended input device "HP Wireless hotkeys" (type: KEYBOARD, id 16)
[    19.534] (**) Option "xkb_model" "pc104"
[    19.534] (**) Option "xkb_layout" "fi"
[    19.534] (WW) Option "xkb_variant" requires a string value
[    19.534] (**) Option "xkb_options" "eurosign:e"
[    19.535] (II) event9  - HP Wireless hotkeys: is tagged by udev as: Keyboard
[    19.535] (II) event9  - HP Wireless hotkeys: device is a keyboard
[    19.535] (II) config/udev: Adding input device HP WMI hotkeys (/dev/input/event19)
[    19.535] (**) HP WMI hotkeys: Applying InputClass "Keyboard catchall"
[    19.535] (**) HP WMI hotkeys: Applying InputClass "evdev keyboard catchall"
[    19.535] (**) HP WMI hotkeys: Applying InputClass "libinput keyboard catchall"
[    19.535] (II) Using input driver 'libinput' for 'HP WMI hotkeys'
[    19.535] (II) systemd-logind: got fd for /dev/input/event19 13:83 fd 47 paused 0
[    19.535] (**) HP WMI hotkeys: always reports core events
[    19.535] (**) Option "Device" "/dev/input/event19"
[    19.535] (**) Option "_source" "server/udev"
[    19.536] (II) event19 - HP WMI hotkeys: is tagged by udev as: Keyboard Switch
[    19.536] (II) event19 - HP WMI hotkeys: device is a keyboard
[    19.536] (II) event19 - HP WMI hotkeys: device removed
[    19.536] (**) Option "config_info" "udev:/sys/devices/virtual/input/input15/event19"
[    19.536] (II) XINPUT: Adding extended input device "HP WMI hotkeys" (type: KEYBOARD, id 17)
[    19.536] (**) Option "xkb_model" "pc104"
[    19.536] (**) Option "xkb_layout" "fi"
[    19.536] (WW) Option "xkb_variant" requires a string value
[    19.536] (**) Option "xkb_options" "eurosign:e"
[    19.536] (II) event19 - HP WMI hotkeys: is tagged by udev as: Keyboard Switch
[    19.536] (II) event19 - HP WMI hotkeys: device is a keyboard
[    19.553] (**) Compx 2.4G Receiver Consumer Control: Applying InputClass "Keyboard catchall"
[    19.553] (**) Compx 2.4G Receiver Consumer Control: Applying InputClass "evdev keyboard catchall"
[    19.553] (**) Compx 2.4G Receiver Consumer Control: Applying InputClass "libinput keyboard catchall"
[    19.553] (II) Using input driver 'libinput' for 'Compx 2.4G Receiver Consumer Control'
[    19.553] (II) systemd-logind: returning pre-existing fd for /dev/input/event4 13:68
[    19.553] (**) Compx 2.4G Receiver Consumer Control: always reports core events
[    19.553] (**) Option "Device" "/dev/input/event4"
[    19.553] (**) Option "_source" "_driver/libinput"
[    19.553] (II) libinput: Compx 2.4G Receiver Consumer Control: is a virtual subdevice
[    19.553] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-3/1-3:1.1/0003:25A7:FA61.0002/input/input5/event4"
[    19.553] (II) XINPUT: Adding extended input device "Compx 2.4G Receiver Consumer Control" (type: KEYBOARD, id 18)
[    19.553] (**) Option "xkb_model" "pc104"
[    19.553] (**) Option "xkb_layout" "fi"
[    19.553] (WW) Option "xkb_variant" requires a string value
[    19.553] (**) Option "xkb_options" "eurosign:e"
[    80.753] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    80.753] (II) modeset(0): Printing DDC gathered Modelines:
[    80.753] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    80.753] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    80.762] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    80.762] (II) modeset(0): Printing DDC gathered Modelines:
[    80.762] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    80.762] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    81.709] (II) modeset(0): Allocate new frame buffer 800x600 stride
[    82.683] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.683] (II) modeset(0): Printing DDC gathered Modelines:
[    82.683] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.683] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.693] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.693] (II) modeset(0): Printing DDC gathered Modelines:
[    82.693] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.693] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.735] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.735] (II) modeset(0): Printing DDC gathered Modelines:
[    82.735] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.735] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.744] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.744] (II) modeset(0): Printing DDC gathered Modelines:
[    82.744] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.744] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.782] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.782] (II) modeset(0): Printing DDC gathered Modelines:
[    82.782] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.782] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.791] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.791] (II) modeset(0): Printing DDC gathered Modelines:
[    82.791] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.791] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.828] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.828] (II) modeset(0): Printing DDC gathered Modelines:
[    82.828] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.828] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.837] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.837] (II) modeset(0): Printing DDC gathered Modelines:
[    82.837] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.837] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.874] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.874] (II) modeset(0): Printing DDC gathered Modelines:
[    82.874] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.874] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    82.883] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    82.883] (II) modeset(0): Printing DDC gathered Modelines:
[    82.883] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    82.883] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.172] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.172] (II) modeset(0): Printing DDC gathered Modelines:
[    84.172] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.172] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.182] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.182] (II) modeset(0): Printing DDC gathered Modelines:
[    84.182] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.182] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.220] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.220] (II) modeset(0): Printing DDC gathered Modelines:
[    84.220] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.220] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.229] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.229] (II) modeset(0): Printing DDC gathered Modelines:
[    84.229] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.229] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.267] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.267] (II) modeset(0): Printing DDC gathered Modelines:
[    84.267] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.267] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.277] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.277] (II) modeset(0): Printing DDC gathered Modelines:
[    84.277] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.277] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.313] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.313] (II) modeset(0): Printing DDC gathered Modelines:
[    84.313] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.313] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.322] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.322] (II) modeset(0): Printing DDC gathered Modelines:
[    84.322] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.322] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.359] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.359] (II) modeset(0): Printing DDC gathered Modelines:
[    84.359] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.359] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    84.368] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    84.368] (II) modeset(0): Printing DDC gathered Modelines:
[    84.368] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    84.368] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    93.088] (II) modeset(0): Allocate new frame buffer 1920x1080 stride
[    94.557] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.557] (II) modeset(0): Printing DDC gathered Modelines:
[    94.557] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.557] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.566] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.566] (II) modeset(0): Printing DDC gathered Modelines:
[    94.566] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.566] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.605] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.605] (II) modeset(0): Printing DDC gathered Modelines:
[    94.605] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.605] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.614] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.614] (II) modeset(0): Printing DDC gathered Modelines:
[    94.614] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.614] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.653] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.653] (II) modeset(0): Printing DDC gathered Modelines:
[    94.653] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.654] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.663] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.663] (II) modeset(0): Printing DDC gathered Modelines:
[    94.663] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.663] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.702] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.702] (II) modeset(0): Printing DDC gathered Modelines:
[    94.702] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.702] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.711] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.711] (II) modeset(0): Printing DDC gathered Modelines:
[    94.711] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.711] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.750] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.750] (II) modeset(0): Printing DDC gathered Modelines:
[    94.750] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.750] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    94.759] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    94.759] (II) modeset(0): Printing DDC gathered Modelines:
[    94.759] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    94.759] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.078] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.078] (II) modeset(0): Printing DDC gathered Modelines:
[    96.078] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.078] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.087] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.087] (II) modeset(0): Printing DDC gathered Modelines:
[    96.087] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.087] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.127] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.127] (II) modeset(0): Printing DDC gathered Modelines:
[    96.127] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.127] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.136] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.136] (II) modeset(0): Printing DDC gathered Modelines:
[    96.136] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.136] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.176] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.176] (II) modeset(0): Printing DDC gathered Modelines:
[    96.176] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.176] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.185] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.185] (II) modeset(0): Printing DDC gathered Modelines:
[    96.185] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.185] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.224] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.224] (II) modeset(0): Printing DDC gathered Modelines:
[    96.224] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.224] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.233] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.233] (II) modeset(0): Printing DDC gathered Modelines:
[    96.233] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.233] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.271] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.271] (II) modeset(0): Printing DDC gathered Modelines:
[    96.271] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.271] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[    96.281] (II) modeset(0): EDID vendor "AUO", prod id 4253
[    96.281] (II) modeset(0): Printing DDC gathered Modelines:
[    96.281] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[    96.281] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   105.027] (II) modeset(0): Allocate new frame buffer 800x600 stride
[   106.458] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.458] (II) modeset(0): Printing DDC gathered Modelines:
[   106.458] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.458] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.469] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.469] (II) modeset(0): Printing DDC gathered Modelines:
[   106.469] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.469] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.526] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.526] (II) modeset(0): Printing DDC gathered Modelines:
[   106.526] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.526] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.536] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.536] (II) modeset(0): Printing DDC gathered Modelines:
[   106.536] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.536] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.575] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.575] (II) modeset(0): Printing DDC gathered Modelines:
[   106.575] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.575] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.584] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.584] (II) modeset(0): Printing DDC gathered Modelines:
[   106.584] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.584] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.622] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.622] (II) modeset(0): Printing DDC gathered Modelines:
[   106.622] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.622] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.632] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.632] (II) modeset(0): Printing DDC gathered Modelines:
[   106.632] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.632] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.671] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.671] (II) modeset(0): Printing DDC gathered Modelines:
[   106.671] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.671] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   106.680] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   106.680] (II) modeset(0): Printing DDC gathered Modelines:
[   106.680] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   106.680] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   107.977] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   107.977] (II) modeset(0): Printing DDC gathered Modelines:
[   107.977] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   107.977] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   107.986] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   107.986] (II) modeset(0): Printing DDC gathered Modelines:
[   107.986] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   107.986] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.024] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.024] (II) modeset(0): Printing DDC gathered Modelines:
[   108.024] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.024] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.034] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.034] (II) modeset(0): Printing DDC gathered Modelines:
[   108.034] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.034] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.072] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.072] (II) modeset(0): Printing DDC gathered Modelines:
[   108.072] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.072] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.082] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.082] (II) modeset(0): Printing DDC gathered Modelines:
[   108.082] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.082] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.119] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.119] (II) modeset(0): Printing DDC gathered Modelines:
[   108.119] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.119] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.128] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.128] (II) modeset(0): Printing DDC gathered Modelines:
[   108.128] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.128] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.166] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.166] (II) modeset(0): Printing DDC gathered Modelines:
[   108.166] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.166] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   108.175] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   108.175] (II) modeset(0): Printing DDC gathered Modelines:
[   108.175] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   108.175] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   112.283] (II) modeset(0): Allocate new frame buffer 1920x1080 stride
[   113.291] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.291] (II) modeset(0): Printing DDC gathered Modelines:
[   113.291] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.291] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.301] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.301] (II) modeset(0): Printing DDC gathered Modelines:
[   113.301] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.301] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.344] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.344] (II) modeset(0): Printing DDC gathered Modelines:
[   113.344] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.344] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.354] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.354] (II) modeset(0): Printing DDC gathered Modelines:
[   113.354] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.354] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.398] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.398] (II) modeset(0): Printing DDC gathered Modelines:
[   113.398] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.398] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.408] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.408] (II) modeset(0): Printing DDC gathered Modelines:
[   113.408] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.408] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.448] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.448] (II) modeset(0): Printing DDC gathered Modelines:
[   113.448] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.448] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.458] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.458] (II) modeset(0): Printing DDC gathered Modelines:
[   113.458] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.458] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.497] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.497] (II) modeset(0): Printing DDC gathered Modelines:
[   113.497] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.497] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   113.507] (II) modeset(0): EDID vendor "AUO", prod id 4253
[   113.507] (II) modeset(0): Printing DDC gathered Modelines:
[   113.507] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[   113.507] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[   887.389] (EE) event20 - ETPS/2 Elantech Touchpad: libinput bug: invalid gesture event GESTURE_EVENT_PINCH in state GESTURE_STATE_NONE
[ 10750.420] (II) config/udev: Adding input device WH-1000XM3 (AVRCP) (/dev/input/event21)
[ 10750.420] (**) WH-1000XM3 (AVRCP): Applying InputClass "Keyboard catchall"
[ 10750.420] (**) WH-1000XM3 (AVRCP): Applying InputClass "evdev keyboard catchall"
[ 10750.420] (**) WH-1000XM3 (AVRCP): Applying InputClass "libinput keyboard catchall"
[ 10750.420] (II) Using input driver 'libinput' for 'WH-1000XM3 (AVRCP)'
[ 10750.421] (II) systemd-logind: got fd for /dev/input/event21 13:85 fd 58 paused 0
[ 10750.421] (**) WH-1000XM3 (AVRCP): always reports core events
[ 10750.421] (**) Option "Device" "/dev/input/event21"
[ 10750.421] (**) Option "_source" "server/udev"
[ 10750.421] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 10750.421] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 10750.421] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 10750.421] (**) Option "config_info" "udev:/sys/devices/virtual/input/input23/event21"
[ 10750.421] (II) XINPUT: Adding extended input device "WH-1000XM3 (AVRCP)" (type: KEYBOARD, id 19)
[ 10750.421] (**) Option "xkb_model" "pc104"
[ 10750.422] (**) Option "xkb_layout" "fi"
[ 10750.422] (WW) Option "xkb_variant" requires a string value
[ 10750.422] (**) Option "xkb_options" "eurosign:e"
[ 10750.422] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 10750.422] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 17703.571] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 17703.574] (II) config/udev: removing device WH-1000XM3 (AVRCP)
[ 17703.575] (**) Option "fd" "58"
[ 17703.575] (II) UnloadModule: "libinput"
[ 17703.575] (II) systemd-logind: releasing fd for 13:85
[ 22648.378] (II) config/udev: Adding input device WH-1000XM3 (AVRCP) (/dev/input/event21)
[ 22648.378] (**) WH-1000XM3 (AVRCP): Applying InputClass "Keyboard catchall"
[ 22648.378] (**) WH-1000XM3 (AVRCP): Applying InputClass "evdev keyboard catchall"
[ 22648.378] (**) WH-1000XM3 (AVRCP): Applying InputClass "libinput keyboard catchall"
[ 22648.378] (II) Using input driver 'libinput' for 'WH-1000XM3 (AVRCP)'
[ 22648.378] (II) systemd-logind: got fd for /dev/input/event21 13:85 fd 88 paused 0
[ 22648.379] (**) WH-1000XM3 (AVRCP): always reports core events
[ 22648.379] (**) Option "Device" "/dev/input/event21"
[ 22648.379] (**) Option "_source" "server/udev"
[ 22648.379] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 22648.379] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 22648.379] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 22648.379] (**) Option "config_info" "udev:/sys/devices/virtual/input/input24/event21"
[ 22648.379] (II) XINPUT: Adding extended input device "WH-1000XM3 (AVRCP)" (type: KEYBOARD, id 19)
[ 22648.379] (**) Option "xkb_model" "pc104"
[ 22648.379] (**) Option "xkb_layout" "fi"
[ 22648.379] (WW) Option "xkb_variant" requires a string value
[ 22648.379] (**) Option "xkb_options" "eurosign:e"
[ 22648.380] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 22648.380] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 23607.938] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 23607.939] (EE) client bug: timer event20 hold: scheduled expiry is in the past (-85ms), your system is too slow
[ 23607.963] (II) config/udev: removing device WH-1000XM3 (AVRCP)
[ 23607.963] (**) Option "fd" "88"
[ 23607.963] (II) UnloadModule: "libinput"
[ 23607.963] (II) systemd-logind: releasing fd for 13:85
[ 24637.699] (EE) client bug: timer event20 tap: scheduled expiry is in the past (-193ms), your system is too slow
[ 24637.699] (EE) client bug: timer event20 hold: scheduled expiry is in the past (-333ms), your system is too slow
[ 24796.709] (EE) client bug: timer event20 tap: scheduled expiry is in the past (-210ms), your system is too slow
[ 24796.709] (EE) client bug: timer event20 hold: scheduled expiry is in the past (-350ms), your system is too slow
[ 25396.990] (II) config/udev: Adding input device WH-1000XM3 (AVRCP) (/dev/input/event21)
[ 25396.990] (**) WH-1000XM3 (AVRCP): Applying InputClass "Keyboard catchall"
[ 25396.990] (**) WH-1000XM3 (AVRCP): Applying InputClass "evdev keyboard catchall"
[ 25396.990] (**) WH-1000XM3 (AVRCP): Applying InputClass "libinput keyboard catchall"
[ 25396.990] (II) Using input driver 'libinput' for 'WH-1000XM3 (AVRCP)'
[ 25396.991] (II) systemd-logind: got fd for /dev/input/event21 13:85 fd 89 paused 0
[ 25396.991] (**) WH-1000XM3 (AVRCP): always reports core events
[ 25396.991] (**) Option "Device" "/dev/input/event21"
[ 25396.991] (**) Option "_source" "server/udev"
[ 25396.991] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 25396.991] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 25396.992] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 25396.992] (**) Option "config_info" "udev:/sys/devices/virtual/input/input25/event21"
[ 25396.992] (II) XINPUT: Adding extended input device "WH-1000XM3 (AVRCP)" (type: KEYBOARD, id 19)
[ 25396.992] (**) Option "xkb_model" "pc104"
[ 25396.992] (**) Option "xkb_layout" "fi"
[ 25396.992] (WW) Option "xkb_variant" requires a string value
[ 25396.992] (**) Option "xkb_options" "eurosign:e"
[ 25396.993] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 25396.993] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 25558.526] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 25558.526] (EE) client bug: timer event20 hold: scheduled expiry is in the past (-71ms), your system is too slow
[ 25558.531] (II) config/udev: removing device WH-1000XM3 (AVRCP)
[ 25558.531] (**) Option "fd" "89"
[ 25558.531] (II) UnloadModule: "libinput"
[ 25558.531] (II) systemd-logind: releasing fd for 13:85
[ 25558.531] (EE) systemd-logind: failed to release device: Device not taken
[ 25562.752] (II) config/udev: Adding input device WH-1000XM3 (AVRCP) (/dev/input/event21)
[ 25562.752] (**) WH-1000XM3 (AVRCP): Applying InputClass "Keyboard catchall"
[ 25562.752] (**) WH-1000XM3 (AVRCP): Applying InputClass "evdev keyboard catchall"
[ 25562.752] (**) WH-1000XM3 (AVRCP): Applying InputClass "libinput keyboard catchall"
[ 25562.752] (II) Using input driver 'libinput' for 'WH-1000XM3 (AVRCP)'
[ 25562.753] (II) systemd-logind: got fd for /dev/input/event21 13:85 fd 89 paused 0
[ 25562.753] (**) WH-1000XM3 (AVRCP): always reports core events
[ 25562.753] (**) Option "Device" "/dev/input/event21"
[ 25562.753] (**) Option "_source" "server/udev"
[ 25562.753] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 25562.753] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 25562.753] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 25562.753] (**) Option "config_info" "udev:/sys/devices/virtual/input/input26/event21"
[ 25562.753] (II) XINPUT: Adding extended input device "WH-1000XM3 (AVRCP)" (type: KEYBOARD, id 19)
[ 25562.753] (**) Option "xkb_model" "pc104"
[ 25562.753] (**) Option "xkb_layout" "fi"
[ 25562.753] (WW) Option "xkb_variant" requires a string value
[ 25562.753] (**) Option "xkb_options" "eurosign:e"
[ 25562.754] (II) event21 - WH-1000XM3 (AVRCP): is tagged by udev as: Keyboard
[ 25562.754] (II) event21 - WH-1000XM3 (AVRCP): device is a keyboard
[ 27213.664] (II) event21 - WH-1000XM3 (AVRCP): device removed
[ 27213.678] (II) config/udev: removing device WH-1000XM3 (AVRCP)
[ 27213.678] (**) Option "fd" "89"
[ 27213.678] (II) UnloadModule: "libinput"
[ 27213.678] (II) systemd-logind: releasing fd for 13:85
[ 31719.411] (EE) event20 - ETPS/2 Elantech Touchpad: client bug: event processing lagging behind by 12ms, your system is too slow
[ 32347.678] (EE) event20 - ETPS/2 Elantech Touchpad: libinput bug: invalid gesture event GESTURE_EVENT_PINCH in state GESTURE_STATE_NONE
[ 32349.279] (EE) event20 - ETPS/2 Elantech Touchpad: libinput bug: invalid gesture event GESTURE_EVENT_PINCH in state GESTURE_STATE_NONE
[ 36550.910] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 36550.910] (II) modeset(0): Printing DDC gathered Modelines:
[ 36550.910] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 36550.910] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 36550.919] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 36550.919] (II) modeset(0): Printing DDC gathered Modelines:
[ 36550.919] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 36550.919] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 50419.724] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 50419.724] (II) modeset(0): Printing DDC gathered Modelines:
[ 50419.724] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 50419.724] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 50419.733] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 50419.733] (II) modeset(0): Printing DDC gathered Modelines:
[ 50419.733] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 50419.733] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 57167.710] (EE) event20 - ETPS/2 Elantech Touchpad: client bug: event processing lagging behind by 14ms, your system is too slow
[ 57412.902] (EE) client bug: timer event20 hold: scheduled expiry is in the past (-99ms), your system is too slow
[ 59238.430] (EE) event20 - ETPS/2 Elantech Touchpad: libinput bug: invalid gesture event GESTURE_EVENT_PINCH in state GESTURE_STATE_NONE
[ 61344.073] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 61344.073] (II) modeset(0): Printing DDC gathered Modelines:
[ 61344.073] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 61344.073] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 61344.083] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 61344.083] (II) modeset(0): Printing DDC gathered Modelines:
[ 61344.083] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 61344.083] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 62493.223] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 62493.223] (II) modeset(0): Printing DDC gathered Modelines:
[ 62493.223] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 62493.223] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 62493.232] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 62493.232] (II) modeset(0): Printing DDC gathered Modelines:
[ 62493.232] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 62493.232] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 65046.860] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 65046.861] (II) modeset(0): Printing DDC gathered Modelines:
[ 65046.861] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 65046.861] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
[ 65046.871] (II) modeset(0): EDID vendor "AUO", prod id 4253
[ 65046.871] (II) modeset(0): Printing DDC gathered Modelines:
[ 65046.871] (II) modeset(0): Modeline "1920x1080"x0.0  141.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (67.0 kHz eP)
[ 65046.871] (II) modeset(0): Modeline "1920x1080"x0.0   94.00  1920 1936 1952 2104  1080 1083 1097 1116 -hsync -vsync (44.7 kHz e)
