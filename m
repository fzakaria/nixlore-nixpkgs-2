From: "jessestricker" <jessestricker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-vaapi-driver requires kernel modesetting
Date: Tue, 19 Apr 2022 00:35:49 +0000
Message-ID: <169245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169245
X-GitHub-Login: jessestricker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Commit 0326d67a58f58ddf6756f3df673bba5d2c9870da introduced support for VAAPI, 
but when I tried to test this using `vainfo` from `libva-utils`, it failed.

### Steps To Reproduce

```
$ NVD_LOG=1 nix shell nixpkgs#libva-utils -c vainfo
libva info: VA-API version 1.14.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
[16546-16546] ../src/vabackend.c:1634       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 0xb29ee0
[16546-16546] ../src/export-buf.c: 171          findCudaDisplay Found 3 EGL devices
[16546-16546] ../src/export-buf.c: 175          findCudaDisplay Got EGL_CUDA_DEVICE_NV value '0' from device 0
[16546-16546] ../src/export-buf.c: 135    checkModesetParameter Checking device file: /dev/dri/renderD128
[16546-16546] ../src/export-buf.c: 145    checkModesetParameter ERROR: This driver requires the nvidia_drm.modeset kernel module parameter set to 1
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
libva info: va_openDriver() returns 1
vaInitialize failed with error code 1 (operation failed),exit
```

### Expected behavior

As this is a hard dependency, I expected *one* of the following:
- `hardware.nvidia.modesetting.enable = true` should be set by default.
- `hardware.opengl.extraPackages` does not contain `nvidia-vaapi-driver`

A less satisfactory option is to merely document this somewhere, maybe in the [GPU](https://nixos.org/manual/nixos/stable/index.html#sec-gpu-accel) section of the manual

### Notify maintainers
@jonringer 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220417.1ffba9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(jesse): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

edit: second paragraph in *Expected behavior*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169245
