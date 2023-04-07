From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Fri, 07 Apr 2023 13:06:08 +0000
Message-ID: <224332.c1500273217@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1500273217
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `NVD_LOG=1` you get more information about the failure:

```console
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
    564867.348165152 [3955711-3955711] ../src/vabackend.c:2165       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 40
    564867.348167860 [3955711-3955711] ../src/vabackend.c:2174       __vaDriverInit_1_0 Now have 0 (0 max) instances
    564867.348169201 [3955711-3955711] ../src/vabackend.c:2197       __vaDriverInit_1_0 Selecting EGL backend
    564867.350982381 [3955711-3955711] ../src/export-buf.c: 147       findGPUIndexFromFd Looking for DRM device index: 1
    564867.351886278 [3955711-3955711] ../src/export-buf.c: 161       findGPUIndexFromFd Found 4 EGL devices
    564867.351922610 [3955711-3955711] ../src/export-buf.c: 170       findGPUIndexFromFd Got EGL_CUDA_DEVICE_NV value '0' for EGLDevice 0
    564867.351924900 [3955711-3955711] ../src/export-buf.c: 176       findGPUIndexFromFd Found drmDeviceIndex: 1
    564867.351926169 [3955711-3955711] ../src/export-buf.c: 208       findGPUIndexFromFd Selecting EGLDevice 0
    564867.352503709 [3955711-3955711] ../src/export-buf.c: 277         egl_initExporter Driver supports 16-bit surfaces
libva info: va_openDriver() returns 0

```
