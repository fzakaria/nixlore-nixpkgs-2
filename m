From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Sat, 06 Feb 2021 19:38:23 +0000
Message-ID: <112031.c774530818@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-774530818
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu  yep, you are rigth:
```
l /run/opengl-driver/lib/dri/i*
lrwxrwxrwx 1 root root 84 Jan  1  1970 /run/opengl-driver/lib/dri/i915_dri.so -> /nix/store/kdzq6ybmj1zanvq9kzjdq5iqrddy7kqa-mesa-20.1.10-drivers/lib/dri/i915_dri.so
lrwxrwxrwx 1 root root 84 Jan  1  1970 /run/opengl-driver/lib/dri/i965_dri.so -> /nix/store/kdzq6ybmj1zanvq9kzjdq5iqrddy7kqa-mesa-20.1.10-drivers/lib/dri/i965_dri.so
lrwxrwxrwx 1 root root 94 Jan  1  1970 /run/opengl-driver/lib/dri/i965_drv_video.la -> /nix/store/kp71kn593b88w5iv2nancmfcd8bmp6ag-intel-vaapi-driver-2.4.1/lib/dri/i965_drv_video.la
lrwxrwxrwx 1 root root 94 Jan  1  1970 /run/opengl-driver/lib/dri/i965_drv_video.so -> /nix/store/kp71kn593b88w5iv2nancmfcd8bmp6ag-intel-vaapi-driver-2.4.1/lib/dri/i965_drv_video.so
lrwxrwxrwx 1 root root 94 Jan  1  1970 /run/opengl-driver/lib/dri/iHD_drv_video.so -> /nix/store/86i1292d7kqsnhlvinyq0fzfb49h3xar-intel-media-driver-20.2.0/lib/dri/iHD_drv_video.so
lrwxrwxrwx 1 root root 84 Jan  1  1970 /run/opengl-driver/lib/dri/iris_dri.so -> /nix/store/kdzq6ybmj1zanvq9kzjdq5iqrddy7kqa-mesa-20.1.10-drivers/lib/dri/iris_dri.so

LIBVA_DRIVER_NAME=i915 vainfo
libva info: VA-API version 1.8.0
libva info: User environment variable requested driver 'i915'
libva info: Trying to open /run/opengl-driver/lib/dri/i915_drv_video.so
libva info: Trying to open /usr/lib/dri/i915_drv_video.so
libva info: Trying to open /usr/lib32/dri/i915_drv_video.so
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```

vaapi expects:
```
 /run/opengl-driver/lib/dri/i915_drv_video.so
```

but the lib is in:
```
/run/opengl-driver/lib/dri/i915_dri.so
```

Here is an naming mismatch. I tried to fastly fix this with `ln` but it is not a proper way to do this (read only fs). The only option is to rewrite some derivation, then test?
