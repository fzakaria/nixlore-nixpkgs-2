From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Fri, 07 Apr 2023 12:58:27 +0000
Message-ID: <224332.c1500266604@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1500266604
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This used to work:

```
╰─λ nvidia-offload vainfo
Trying display: wayland
libva info: VA-API version 1.17.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
libva info: va_openDriver() returns 1
vaInitialize failed with error code 1 (operation failed),exit

╰─λ file (readlink /run/opengl-driver/lib/dri/nvidia_drv_video.so)
/nix/store/4s8pxgva2xfg618gs1jilqm3ksisjc8f-nvidia-vaapi-driver-0.0.9/lib/dri/nvidia_drv_video.so: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```

NOTES:
1. I had glxgears running on this GPU in another window, so the GPU was on;
2. I have `LIBVA_DRIVER_NAME="nvidia"` in the `nvidia-offload` as I always had.


I'll try to bisect it later.
