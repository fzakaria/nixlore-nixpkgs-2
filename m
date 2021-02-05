From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Fri, 05 Feb 2021 18:06:52 +0000
Message-ID: <112031.c774195537@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-774195537
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing somehow `i965_drv_video` is missing?

```
❯  l /run/opengl-driver/lib/dri/i*
lrwxrwxrwx 3 root root 83 Dec 31  1969 /run/opengl-driver/lib/dri/i915_dri.so -> /nix/store/9iq6yn660aj0kqnm8hnmyqkiq9d43sbj-mesa-20.3.3-drivers/lib/dri/i915_dri.so
lrwxrwxrwx 3 root root 83 Dec 31  1969 /run/opengl-driver/lib/dri/i965_dri.so -> /nix/store/9iq6yn660aj0kqnm8hnmyqkiq9d43sbj-mesa-20.3.3-drivers/lib/dri/i965_dri.so
lrwxrwxrwx 3 root root 94 Dec 31  1969 /run/opengl-driver/lib/dri/i965_drv_video.la -> /nix/store/155bd5z3dbyqrqcz399svbdnhhi3jf3q-intel-vaapi-driver-2.4.1/lib/dri/i965_drv_video.la
lrwxrwxrwx 3 root root 94 Dec 31  1969 /run/opengl-driver/lib/dri/i965_drv_video.so -> /nix/store/155bd5z3dbyqrqcz399svbdnhhi3jf3q-intel-vaapi-driver-2.4.1/lib/dri/i965_drv_video.so
lrwxrwxrwx 2 root root 94 Dec 31  1969 /run/opengl-driver/lib/dri/iHD_drv_video.so -> /nix/store/82335mbcz0g51f1yc89swwjr8ajh2d7m-intel-media-driver-21.1.1/lib/dri/iHD_drv_video.so
lrwxrwxrwx 3 root root 83 Dec 31  1969 /run/opengl-driver/lib/dri/iris_dri.so -> /nix/store/9iq6yn660aj0kqnm8hnmyqkiq9d43sbj-mesa-20.3.3-drivers/lib/dri/iris_dri.so
❯ vainfo
libva info: VA-API version 1.10.0
libva info: User environment variable requested driver 'iHD'
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_10
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.10 (libva 2.10.0)
vainfo: Driver version: Intel iHD driver for Intel(R) Gen Graphics - 21.1.1 ()
vainfo: Supported profile and entrypoints
      VAProfileNone                   : VAEntrypointVideoProc
      VAProfileNone                   : VAEntrypointStats
      VAProfileMPEG2Simple            : VAEntrypointVLD
      VAProfileMPEG2Simple            : VAEntrypointEncSlice
      VAProfileMPEG2Main              : VAEntrypointVLD
      VAProfileMPEG2Main              : VAEntrypointEncSlice
      VAProfileH264Main               : VAEntrypointVLD
      VAProfileH264Main               : VAEntrypointEncSlice
      VAProfileH264Main               : VAEntrypointFEI
      VAProfileH264Main               : VAEntrypointEncSliceLP
      VAProfileH264High               : VAEntrypointVLD
      VAProfileH264High               : VAEntrypointEncSlice
      VAProfileH264High               : VAEntrypointFEI
      VAProfileH264High               : VAEntrypointEncSliceLP
      VAProfileVC1Simple              : VAEntrypointVLD
      VAProfileVC1Main                : VAEntrypointVLD
      VAProfileVC1Advanced            : VAEntrypointVLD
      VAProfileJPEGBaseline           : VAEntrypointVLD
      VAProfileJPEGBaseline           : VAEntrypointEncPicture
      VAProfileH264ConstrainedBaseline: VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointEncSlice
      VAProfileH264ConstrainedBaseline: VAEntrypointFEI
      VAProfileH264ConstrainedBaseline: VAEntrypointEncSliceLP
      VAProfileVP8Version0_3          : VAEntrypointVLD
      VAProfileVP8Version0_3          : VAEntrypointEncSlice
      VAProfileHEVCMain               : VAEntrypointVLD
      VAProfileHEVCMain               : VAEntrypointEncSlice
      VAProfileHEVCMain               : VAEntrypointFEI
      VAProfileHEVCMain10             : VAEntrypointVLD
      VAProfileHEVCMain10             : VAEntrypointEncSlice
      VAProfileVP9Profile0            : VAEntrypointVLD
      VAProfileVP9Profile2            : VAEntrypointVLD
```
