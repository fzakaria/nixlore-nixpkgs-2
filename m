From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Thu, 27 Jan 2022 22:16:03 +0000
Message-ID: <157061.c1023688565@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1023688565
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabled
- media.ffmpeg.vaapi.enabled
- media.rdd-ffmpeg.enabled
- media.navigator.mediadatadecoder_vpx_enabled

on Firefox 96.0.2 on sway/wlroots. Confirmed it's not working.

```
[RDD 157209: MediaSupervisor #1]: D/PlatformDecoderModule Agnostic decoder supports requested type
[RDD 157209: MediaPDecoder #1]: D/PlatformDecoderModule Initialising VA-API FFmpeg decoder
libva info: VA-API version 1.13.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/iHD_drv_video.so
libva info: va_openDriver() returns -1
libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/dri/i965_drv_video.so
[Child 156806: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7fa7c56d9100] ::PrepareTrimmers: sample[0,21000] no trimming information
[Child 156806: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type
libva info: Trying to open /usr/lib32/dri/i965_drv_video.so
[Child 156806: MediaPDecoder #1]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/i965_drv_video.so
libva info: va_openDriver() returns -1
[RDD 157209: MediaPDecoder #1]: D/PlatformDecoderModule Failed to create VA-API device context
[RDD 157209: MediaPDecoder #1]: D/PlatformDecoderModule Initialising FFmpeg decoder.
```

The shared libraries it tries to open do exist.

```
❯ ls -lah /run/opengl-driver/lib/dri
total 104K
dr-xr-xr-x 1 root root 782  1. Jan 1970  .
dr-xr-xr-x 1 root root 580  1. Jan 1970  ..
lrwxrwxrwx 2 root root  85  1. Jan 1970  crocus_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/crocus_dri.so
lrwxrwxrwx 2 root root  83  1. Jan 1970  i830_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/i830_dri.so
lrwxrwxrwx 2 root root  83  1. Jan 1970  i915_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/i915_dri.so
lrwxrwxrwx 2 root root  83  1. Jan 1970  i965_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/i965_dri.so
lrwxrwxrwx 2 root root  94  1. Jan 1970  i965_drv_video.la -> /nix/store/8qk6rxl92m4g8lipqf3zv3wa9j21dsmk-intel-vaapi-driver-2.4.1/lib/dri/i965_drv_video.la
lrwxrwxrwx 2 root root  94  1. Jan 1970  i965_drv_video.so -> /nix/store/8qk6rxl92m4g8lipqf3zv3wa9j21dsmk-intel-vaapi-driver-2.4.1/lib/dri/i965_drv_video.so
lrwxrwxrwx 2 root root  94  1. Jan 1970  iHD_drv_video.so -> /nix/store/ni5fdy63m8155hzpi75f86j5cfr5rw33-intel-media-driver-22.1.1/lib/dri/iHD_drv_video.so
lrwxrwxrwx 2 root root  83  1. Jan 1970  iris_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/iris_dri.so
lrwxrwxrwx 2 root root  89  1. Jan 1970  kms_swrast_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/kms_swrast_dri.so
lrwxrwxrwx 2 root root  86  1. Jan 1970  nouveau_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/nouveau_dri.so
lrwxrwxrwx 2 root root  92  1. Jan 1970  nouveau_drv_video.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/nouveau_drv_video.so
lrwxrwxrwx 2 root root  92  1. Jan 1970  nouveau_vieux_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/nouveau_vieux_dri.so
lrwxrwxrwx 2 root root  96  1. Jan 1970  nvidia_drv_video.so -> /nix/store/vmwjkgdmjqamakdwnii6wgxal9j4hbir-libva-vdpau-driver-0.7.4/lib/dri/nvidia_drv_video.so
lrwxrwxrwx 2 root root  83  1. Jan 1970  r200_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/r200_dri.so
lrwxrwxrwx 2 root root  83  1. Jan 1970  r300_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/r300_dri.so
lrwxrwxrwx 2 root root  83  1. Jan 1970  r600_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/r600_dri.so
lrwxrwxrwx 2 root root  89  1. Jan 1970  r600_drv_video.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/r600_drv_video.so
lrwxrwxrwx 2 root root  85  1. Jan 1970  radeon_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/radeon_dri.so
lrwxrwxrwx 2 root root  87  1. Jan 1970  radeonsi_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/radeonsi_dri.so
lrwxrwxrwx 2 root root  93  1. Jan 1970  radeonsi_drv_video.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/radeonsi_drv_video.so
lrwxrwxrwx 2 root root  93  1. Jan 1970  s3g_drv_video.so -> /nix/store/vmwjkgdmjqamakdwnii6wgxal9j4hbir-libva-vdpau-driver-0.7.4/lib/dri/s3g_drv_video.so
lrwxrwxrwx 2 root root  85  1. Jan 1970  swrast_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/swrast_dri.so
lrwxrwxrwx 2 root root  95  1. Jan 1970  vdpau_drv_video.la -> /nix/store/vmwjkgdmjqamakdwnii6wgxal9j4hbir-libva-vdpau-driver-0.7.4/lib/dri/vdpau_drv_video.la
lrwxrwxrwx 2 root root  95  1. Jan 1970  vdpau_drv_video.so -> /nix/store/vmwjkgdmjqamakdwnii6wgxal9j4hbir-libva-vdpau-driver-0.7.4/lib/dri/vdpau_drv_video.so
lrwxrwxrwx 2 root root  89  1. Jan 1970  virtio_gpu_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/virtio_gpu_dri.so
lrwxrwxrwx 2 root root  85  1. Jan 1970  vmwgfx_dri.so -> /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri/vmwgfx_dri.so
```

On Intel 8th gen iGPU with VA-API support looking just fine.

```
libva info: VA-API version 1.13.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_13
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.13 (libva 2.13.0)
vainfo: Driver version: Intel iHD driver for Intel(R) Gen Graphics - 22.1.1 ()
vainfo: Supported profile and entrypoints
      VAProfileNone                   :	VAEntrypointVideoProc
      VAProfileNone                   :	VAEntrypointStats
      VAProfileMPEG2Simple            :	VAEntrypointVLD
      VAProfileMPEG2Simple            :	VAEntrypointEncSlice
      VAProfileMPEG2Main              :	VAEntrypointVLD
      VAProfileMPEG2Main              :	VAEntrypointEncSlice
      VAProfileH264Main               :	VAEntrypointVLD
      VAProfileH264Main               :	VAEntrypointEncSlice
      VAProfileH264Main               :	VAEntrypointFEI
      VAProfileH264Main               :	VAEntrypointEncSliceLP
      VAProfileH264High               :	VAEntrypointVLD
      VAProfileH264High               :	VAEntrypointEncSlice
      VAProfileH264High               :	VAEntrypointFEI
      VAProfileH264High               :	VAEntrypointEncSliceLP
      VAProfileVC1Simple              :	VAEntrypointVLD
      VAProfileVC1Main                :	VAEntrypointVLD
      VAProfileVC1Advanced            :	VAEntrypointVLD
      VAProfileJPEGBaseline           :	VAEntrypointVLD
      VAProfileJPEGBaseline           :	VAEntrypointEncPicture
      VAProfileH264ConstrainedBaseline:	VAEntrypointVLD
      VAProfileH264ConstrainedBaseline:	VAEntrypointEncSlice
      VAProfileH264ConstrainedBaseline:	VAEntrypointFEI
      VAProfileH264ConstrainedBaseline:	VAEntrypointEncSliceLP
      VAProfileVP8Version0_3          :	VAEntrypointVLD
      VAProfileVP8Version0_3          :	VAEntrypointEncSlice
      VAProfileHEVCMain               :	VAEntrypointVLD
      VAProfileHEVCMain               :	VAEntrypointEncSlice
      VAProfileHEVCMain               :	VAEntrypointFEI
      VAProfileHEVCMain10             :	VAEntrypointVLD
      VAProfileHEVCMain10             :	VAEntrypointEncSlice
      VAProfileVP9Profile0            :	VAEntrypointVLD
      VAProfileVP9Profile2            :	VAEntrypointVLD
```
