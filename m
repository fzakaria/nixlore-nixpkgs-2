From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Sun, 02 Apr 2023 07:44:32 +0000
Message-ID: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like some system paths are missing when using NVIDIA on Wayland if you follow the NixOS NVIDIA guide?
I've tried to add `nvidia-vaapi-driver` and `egl-wayland` without luck: 

```shell
{ config, pkgs, lib, ... }: {
  services.xserver.videoDrivers = [ "nvidia" ]; # Wayland
  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.beta;

    # Open drivers (NVreg_OpenRmEnableUnsupportedGpus=1)
    open = true;

    # nvidia-drm.modeset=1
    modesetting.enable = true;

    # Allow headless mode
    nvidiaPersistenced = true;

    # NVreg_PreserveVideoMemoryAllocations=1
    powerManagement.enable = true;
  };

  # Hardware acceleration
  hardware.opengl = {
    enable = true;

    # Vulkan
    driSupport = true;
    
    # VA-API
    extraPackages = with pkgs; [
      vaapiVdpau
      libvdpau-va-gl

      # Test
      nvidia-vaapi-driver
    ];
  };

  # Test
  environment.systemPackages = with pkgs; [
    nvidia-vaapi-driver
    egl-wayland
  ];
}
```

---

Here's 2 examples:

```shell
$ brave --enable-features=UseOzonePlatform --ozone-platform=wayland
MESA-LOADER: failed to retrieve device information
MESA-LOADER: failed to open nvidia-drm: /run/opengl-driver/lib/dri/nvidia-drm_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: nvidia-drm
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: zink
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load swrast driver
```

`nvidia-drm_dri.so` is nowhere in the system even though the module is loaded:
```shell
$ lsmod | grep nvidia
nvidia_uvm           1630208  0
nvidia_drm             94208  18
nvidia_modeset       1761280  5 nvidia_drm
video                  73728  2 asus_wmi,nvidia_modeset
nvidia               7393280  310 nvidia_uvm,nvidia_modeset
drm_kms_helper        233472  1 nvidia_drm
drm                   675840  19 drm_kms_helper,nvidia,nvidia_drm
i2c_core              131072  5 drm_kms_helper,nvidia,i2c_piix4,i2c_dev,drm
backlight              28672  4 video,asus_wmi,drm,nvidia_modeset
```

Multiple OpenGL libraries are owned by `root:root`?
```
$ l /run/opengl-driver/lib/dri/nvidia-drm_dri.so
ls: cannot access '/run/opengl-driver/lib/dri/nvidia-drm_dri.so': No such file or directory

$ l /run/opengl-driver/lib/dri/zink_dri.so
lrwxrwxrwx 1 root root 83 Jan  1  1970 /run/opengl-driver/lib/dri/zink_dri.so -> /nix/store/lfglc4z10mv986njfb56xcgadcp2r997-mesa-22.3.7-drivers/lib/dri/zink_dri.so

$ l /run/opengl-driver/lib/dri/kms_swrast_dri.so
lrwxrwxrwx 1 root root 89 Jan  1  1970 /run/opengl-driver/lib/dri/kms_swrast_dri.so -> /nix/store/lfglc4z10mv986njfb56xcgadcp2r997-mesa-22.3.7-drivers/lib/dri/kms_swrast_dri.so

$ /run/opengl-driver/lib/dri/swrast_dri.so
lrwxrwxrwx 1 root root 85 Jan  1  1970 /run/opengl-driver/lib/dri/swrast_dri.so -> /nix/store/lfglc4z10mv986njfb56xcgadcp2r997-mesa-22.3.7-drivers/lib/dri/swrast_dri.so
```

---

From my understanding this causes hardware acceleration to be disabled in Chromium based browsers like Brave:
```
Graphics Feature Status
- Canvas: Hardware accelerated
- Canvas out-of-process rasterization: Disabled
- Direct Rendering Display Compositor: Disabled
- Compositing: Software only. Hardware acceleration disabled
- Multiple Raster Threads: Enabled
- OpenGL: Enabled
- Rasterization: Hardware accelerated
- Raw Draw: Disabled
- Video Decode: Hardware accelerated
- Video Encode: Software only. Hardware acceleration disabled
- Vulkan: Disabled
- WebGL: Hardware accelerated but at reduced performance
- WebGL2: Hardware accelerated but at reduced performance
- WebGPU: Disabled
```

I wonder if this is the reason for VirtIO failing to bring up Spice Display with OpenGL 3D Acceleration?
```shell
libvirt.libvirtError: internal error: process exited while connecting to monitor: 2023-04-02T07:34:12.090390Z qemu-system-x86_64: egl: eglInitialize failed
2023-04-02T07:34:12.090441Z qemu-system-x86_64: Failed to initialize EGL render node for SPICE GL
```

---

Is something missing in the packaging step for NVIDIA drivers?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224332
