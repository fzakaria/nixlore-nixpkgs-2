From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Tue, 04 Apr 2023 17:57:18 +0000
Message-ID: <224332.c1496376486@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1496376486
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > MESA-LOADER: failed to open nvidia-drm: /run/opengl-driver/lib/dri/nvidia-drm_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
> 
> This is a a part of `nvidia-vaapi-driver`, the nvidia driver does not have an official libva driver.

Is there any workaround like using a different driver other than `GBM_BACKEND = "nvidia-drm"`?

> Specifically it appears to find the library but fail due to a Permission denied error. Whether that deals with loading the library or something during initialization of that library I cannot tell from these logs.

Thanks for pointing it out, I updated OP.

Shouldn't these be owned by `video` group instead of `root:root`?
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
