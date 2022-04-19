From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86videointel: 2019-12-09 -> 2021-01-15
Date: Tue, 19 Apr 2022 11:21:53 +0000
Message-ID: <169308.c1102523959@nixpkgs.nixlore.dev>
In-Reply-To: <169308@nixpkgs.nixlore.dev>
References: <169308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169308#issuecomment-1102523959
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a `11th Gen Intel(R) Core(TM) i7-11800H` CPU. To test without migrating to `master` (I am using `nixos-21.11` branch), I decided to do a override via overlay:

```diff
diff --git a/nixos/xserver.nix b/nixos/xserver.nix
index 758f90c..5202888 100644
--- a/nixos/xserver.nix
+++ b/nixos/xserver.nix
@@ -7,8 +7,9 @@
   services = {
     xserver = {
       enable = true;
-      # Recommended for modesetting drivers
-      useGlamor = true;
+      videoDrivers = [ "intel" ];
+      # # Recommended for modesetting drivers
+      # useGlamor = true;
 
       # Configure LightDM
       displayManager = {
diff --git a/overlays/default.nix b/overlays/default.nix
index aef5361..2c6ff41 100644
--- a/overlays/default.nix
+++ b/overlays/default.nix
@@ -28,6 +28,21 @@ in
           inputs.nixpkgs-review.packages.${system}.nixpkgs-review-sandbox
         else
           inputs.nixpkgs-review.packages.${system}.nixpkgs-review;
+
+      xorg = prev.xorg // {
+        xf86videointel = prev.xorg.xf86videointel.overrideAttrs (attrs: {
+          # the update script only works with released tarballs :-/
+          name = "xf86-video-intel-2021-01-15";
+          src = prev.fetchFromGitLab {
+            domain = "gitlab.freedesktop.org";
+            group = "xorg";
+            owner = "driver";
+            repo = "xf86-video-intel";
+            rev = "31486f40f8e8f8923ca0799aea84b58799754564";
+            sha256 = "sha256-nqT9VZDb2kAC72ot9UCdwEkM1uuP9NriJePulzrdZlM=";
+          };
+        });
+      };
     })
   ];
 }
```
Logs from X.org:

```
$ cat /var/log/X.0.log | grep -i intel
[     9.666] (**) |-->Screen "Screen-intel[0]" (0)
[     9.666] (**) |   |-->Device "Device-intel[0]"
[     9.666] (==) No monitor specified for screen "Screen-intel[0]".
[     9.674] (**) ModulePath set to "/nix/store/0mzxxi7pywfas8xjv1bvgj9rf7pdcwz6-xf86-video-intel-2021-01-15/lib,/nix/store/0mzxxi7pywfas8xjv1bvgj9rf7pdcwz6-xf86-video-intel-2021-01-15/lib/xorg/modules/drivers,/nix/store/7g9m97wqrbzq8ylprigpjp2nq95q5487-xorg-server-1.20.13/lib/xorg/modules,/nix/store/7g9m97wqrbzq8ylprigpjp2nq95q5487-xorg-server-1.20.13/lib/xorg/modules/drivers,/nix/store/7g9m97wqrbzq8ylprigpjp2nq95q5487-xorg-server-1.20.13/lib/xorg/modules/extensions,/nix/store/h44mcf5k7v7ma9j7155dri915lvn0km7-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/b671h8rkcad7ianidpmkfmgky9z55v95-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
[     9.680] (II) LoadModule: "intel"
[     9.680] (II) Loading /nix/store/0mzxxi7pywfas8xjv1bvgj9rf7pdcwz6-xf86-video-intel-2021-01-15/lib/xorg/modules/drivers/intel_drv.so
[     9.682] (II) Module intel: vendor="X.Org Foundation"
[     9.682] (II) intel: Driver for Intel(R) Integrated Graphics Chipsets:
[     9.683] (II) intel: Driver for Intel(R) HD Graphics
[     9.683] (II) intel: Driver for Intel(R) Iris(TM) Graphics
[     9.683] (II) intel: Driver for Intel(R) Iris(TM) Pro Graphics
[     9.692] (II) intel(0): Using Kernel Mode Setting driver: i915, version 1.6.0 20201103
[     9.705] (--) intel(0): Integrated Graphics Chipset: Intel(R) HD Graphics
[     9.705] (--) intel(0): CPU: x86-64, sse2, sse3, ssse3, sse4.1, sse4.2, avx, avx2; using a maximum of 8 threads
[     9.705] (II) intel(0): Creating default Display subsection in Screen section
	"Screen-intel[0]" for depth/fbbpp 24/32
[     9.705] (==) intel(0): Depth 24, (--) framebuffer bpp 32
[     9.705] (==) intel(0): RGB weight 888
[     9.705] (==) intel(0): Default visual is TrueColor
[     9.706] (II) intel(0): Output eDP1 has no monitor section
[     9.706] (**) intel(0): Found backlight control interface intel_backlight (type 'raw') for output eDP1
[     9.706] (II) intel(0): Enabled output eDP1
[     9.706] (II) intel(0): Output DP1 has no monitor section
[     9.706] (II) intel(0): Enabled output DP1
[     9.706] (--) intel(0): Using a maximum size of 256x256 for hardware cursors
[     9.706] (II) intel(0): Output VIRTUAL1 has no monitor section
[     9.706] (II) intel(0): Enabled output VIRTUAL1
[     9.706] (--) intel(0): Output eDP1 using initial mode 1920x1080 on pipe 0
[     9.706] (==) intel(0): TearFree enabled
[     9.706] (==) intel(0): Using gamma correction (1.0, 1.0, 1.0)
[     9.706] (==) intel(0): DPI set to (96, 96)
[     9.707] (II) intel(0): SNA initialized with generic backend
[     9.707] (==) intel(0): Backing store enabled
[     9.707] (==) intel(0): Silken mouse enabled
[     9.707] (II) intel(0): HW Cursor enabled
[     9.708] (==) intel(0): DPMS enabled
[     9.708] (==) intel(0): Display hotplug detection enabled
[     9.708] (II) intel(0): Textured video not supported on this hardware or backend
[     9.708] (II) intel(0): [DRI2] Setup complete
[     9.708] (II) intel(0): [DRI2]   DRI driver: i965
[     9.708] (II) intel(0): [DRI2]   VDPAU driver: va_gl
[     9.708] (II) intel(0): direct rendering: DRI2 DRI3 enabled
[     9.708] (II) intel(0): hardware support for Present enabled
[     9.886] (II) intel(0): switch to mode 1920x1080@144.0 on eDP1 using pipe 0, position (0, 0), rotation normal, reflection none
[     9.898] (II) intel(0): Setting screen physical size to 508 x 285
[    11.710] (II) intel(0): EDID vendor "AUO", prod id 44944
[    11.710] (II) intel(0): Using EDID range info for horizontal sync
[    11.710] (II) intel(0): Using EDID range info for vertical refresh
[    11.710] (II) intel(0): Printing DDC gathered Modelines:
[    11.710] (II) intel(0): Modeline "1920x1080"x0.0  353.80  1920 2028 2076 2080  1080 1083 1088 1180 -hsync -vsync (170.1 kHz eP)
[    11.710] (II) intel(0): Modeline "1920x1080"x0.0  143.00  1920 2028 2076 2080  1080 1083 1088 1142 -hsync -vsync (68.8 kHz e)
```

This driver is not optimized for such a new CPU, so there a bunch of glitches when composite is enabled. Turning off the composite fixes the issues, and it is mostly usable.

So it looks mostly fine. I still wouldn't recommend anyone using this driver, unless they suffers from specific issues.
