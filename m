From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench5: add compute benchmark support
Date: Wed, 19 Aug 2020 21:56:19 +0000
Message-ID: <89124.rc473362830@nixpkgs.nixlore.dev>
In-Reply-To: <89124.rc467422737@nixpkgs.nixlore.dev>
References: <89124@nixpkgs.nixlore.dev> <89124.rc467422737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89124#discussion_r473362830
X-GitHub-Login: timokau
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

Yes, the usual naming convention is that `libsomething.so` will link to the latest version, `libsomething.so.n` will link to version `n`. So in this case, it might break if `libvulkan` 2 is released.
