From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench5: add compute benchmark support
Date: Wed, 19 Aug 2020 18:32:28 +0000
Message-ID: <89124.rc473239448@nixpkgs.nixlore.dev>
In-Reply-To: <89124.rc467422737@nixpkgs.nixlore.dev>
References: <89124@nixpkgs.nixlore.dev> <89124.rc467422737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89124#discussion_r473239448
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/geekbench/default.nix b/pkgs/tools/misc/geekbench/default.nix
> @@ -15,12 +15,19 @@ stdenv.mkDerivation rec {
> [...]
>      cp -r geekbench.plar geekbench5 geekbench_x86_64 $out/bin
>  
> +    # needed for compute benchmark
> +    ln -s ${linuxPackages.nvidia_x11}/lib/libcuda.so $out/lib/
> +    ln -s ${ocl-icd}/lib/libOpenCL.so $out/lib/
> +    ln -s ${ocl-icd}/lib/libOpenCL.so.1 $out/lib/
> +    ln -s ${vulkan-loader}/lib/libvulkan.so $out/lib/
> +    ln -s ${vulkan-loader}/lib/libvulkan.so.1 $out/lib/

There is actually just one version, with different names.

```
ls -la ${ocl-icd}/lib/
-r-xr-xr-x 1 nobody nogroup    994 Jan  1  1970 libOpenCL.la
lrwxrwxrwx 1 nobody nogroup     18 Jan  1  1970 libOpenCL.so -> libOpenCL.so.1.0.0
lrwxrwxrwx 1 nobody nogroup     18 Jan  1  1970 libOpenCL.so.1 -> libOpenCL.so.1.0.0
-r-xr-xr-x 1 nobody nogroup 150576 Jan  1  1970 libOpenCL.so.1.0.0
dr-xr-xr-x 2 nobody nogroup   4096 Jan  1  1970 pkgconfig
```

```
ls -la ${vulkan-loader}/lib/
lrwxrwxrwx 1 nobody nogroup     14 Jan  1  1970 libvulkan.so -> libvulkan.so.1
lrwxrwxrwx 1 nobody nogroup     20 Jan  1  1970 libvulkan.so.1 -> libvulkan.so.1.2.131
-r-xr-xr-x 1 nobody nogroup 458168 Jan  1  1970 libvulkan.so.1.2.131
```
