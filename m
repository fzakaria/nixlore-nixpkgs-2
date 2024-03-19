From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [vmware-guest] Graphical Issues in NixOS as VMware Guest Machine (mostly chromium and vscode)
Date: Tue, 19 Mar 2024 10:35:28 +0000
Message-ID: <239598.c2006757320@nixpkgs.nixlore.dev>
In-Reply-To: <239598@nixpkgs.nixlore.dev>
References: <239598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239598#issuecomment-2006757320
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the env var `WEBKIT_DISABLE_COMPOSITING_MODE=1` may be a softer way to work around working across the board.

I'm having similar issues with VMware (Fusion on Aarch64), everything appears to work yet it doesn't (it used to work before an update I can't pinpoint)...

Kernel is happy:

```
$ dmesg | grep vmwgfx
[    2.194523] vmwgfx 0000:00:0f.0: [drm] Register MMIO at 0x0x000000003d000000 size is 4096 kiB
[    2.194527] vmwgfx 0000:00:0f.0: [drm] VRAM at 0x0000000070000000 size is 131072 kiB
[    2.194532] vmwgfx 0000:00:0f.0: [drm] Running on SVGA version 3.
[    2.194535] vmwgfx 0000:00:0f.0: [drm] Capabilities: cursor, cursor bypass, alpha cursor, 3D, pitchlock, irq mask, traces, command buffers, command buffers 2, gbobject, dx, hp cmd queue, no bb restriction, cap2 register, 
[    2.194538] vmwgfx 0000:00:0f.0: [drm] Capabilities2: grow otable, intra surface copy, dx2, gb memsize 2, screendma reg, otable ptdepth2, non ms to ms stretchblt, cursor mob, mshint, cb max size 4mb, dx3, frame type, trace full fb, extra regs, lo staging, 
[    2.194538] vmwgfx 0000:00:0f.0: [drm] DMA map mode: Caching DMA mappings.
[    2.194578] vmwgfx 0000:00:0f.0: [drm] Legacy memory limits: VRAM = 4096 kB, FIFO = 256 kB, surface = 524288 kB
[    2.194579] vmwgfx 0000:00:0f.0: [drm] MOB limits: max mob size = 1048576 kB, max mob pages = 524288
[    2.194581] vmwgfx 0000:00:0f.0: [drm] Maximum display memory size is 262144 kiB
[    2.199207] vmwgfx 0000:00:0f.0: [drm] No GMR memory available. Graphics memory resources are very limited.
[    2.199266] vmwgfx 0000:00:0f.0: [drm] Screen Target display unit initialized
[    2.199604] vmwgfx 0000:00:0f.0: [drm] Using command buffers with DMA pool.
[    2.199613] vmwgfx 0000:00:0f.0: [drm] Available shader model: SM_5_1X.
[    2.200016] [drm] Initialized vmwgfx 2.20.0 20211206 for 0000:00:0f.0 on minor 0
[    2.202553] vmwgfx 0000:00:0f.0: [drm] fb0: vmwgfxdrmfb frame buffer device
```

mesa tool looks good (I guess? is this supposed to say `Gallium on SVGA3D` these days?):

```
$ nix-shell -p glxinfo --run 'env LIBGL_DEBUG=verbose glxinfo -B'
name of display: :0
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/lloeki/.drirc: No such file or directory.
using driver vmwgfx for 4
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/lloeki/.drirc: No such file or directory.
pci id for fd 4: 15ad:0406, driver vmwgfx
MESA-LOADER: dlopen(/run/opengl-driver/lib/dri/vmwgfx_dri.so)
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/lloeki/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/lloeki/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/lloeki/.drirc: No such file or directory.
Using DRI3 for screen 0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: VMware, Inc. (0x15ad)
    Device: SVGA3D; build: RELEASE;  LLVM; (0x406)
    Version: 24.0.2
    Accelerated: no
    Video memory: 1MB
    Unified memory: no
    Preferred profile: core (0x1)
    Max core profile version: 4.3
    Max compat profile version: 4.3
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.1
OpenGL vendor string: VMware, Inc.
OpenGL renderer string: SVGA3D; build: RELEASE;  LLVM;
OpenGL core profile version string: 4.3 (Core Profile) Mesa 24.0.2
OpenGL core profile shading language version string: 4.30
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.3 (Compatibility Profile) Mesa 24.0.2
OpenGL shading language version string: 4.30
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.1 Mesa 24.0.2
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.10
```

But it seems like everything else falls back to software rendering via llvmpipe or something.

Strangely every driver seems to symlink to `armada`?

```
$ ls -l /run/opengl-driver/lib/dri/
total 47092
-r-xr-xr-x 1 root root 31545632 Jan  1  1970 armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 d3d12_dri.so -> armada-drm_dri.so
-r-xr-xr-x 1 root root 16671728 Jan  1  1970 d3d12_drv_video.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 etnaviv_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 exynos_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 gm12u320_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 hdlcd_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 hx8357d_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 ili9163_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 ili9225_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 ili9341_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 ili9486_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 imx-dcss_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 imx-drm_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 imx-lcdif_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 ingenic-drm_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 kgsl_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 kirin_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 kms_swrast_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 komeda_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 lima_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 mali-dp_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 mcde_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 mediatek_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 meson_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 mi0283qt_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 msm_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 mxsfb-drm_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 nouveau_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       18 Jan  1  1970 nouveau_drv_video.so -> d3d12_drv_video.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 panel-mipi-dbi_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 panfrost_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 pl111_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 r300_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 r600_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       18 Jan  1  1970 r600_drv_video.so -> d3d12_drv_video.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 radeonsi_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       18 Jan  1  1970 radeonsi_drv_video.so -> d3d12_drv_video.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 rcar-du_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 repaper_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 rockchip_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 st7586_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 st7735r_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 sti_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 stm_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 sun4i-drm_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 swrast_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 tegra_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 udl_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 v3d_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 vc4_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 virtio_gpu_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       18 Jan  1  1970 virtio_gpu_drv_video.so -> d3d12_drv_video.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 vmwgfx_dri.so -> armada-drm_dri.so
lrwxrwxrwx 1 root root       17 Jan  1  1970 zink_dri.so -> armada-drm_dri.so
```
