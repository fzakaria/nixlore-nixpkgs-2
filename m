From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench5: add compute benchmark support
Date: Sun, 09 Aug 2020 02:01:37 +0000
Message-ID: <89124.rc467524815@nixpkgs.nixlore.dev>
In-Reply-To: <89124.rc467422737@nixpkgs.nixlore.dev>
References: <89124@nixpkgs.nixlore.dev> <89124.rc467422737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89124#discussion_r467524815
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

That's what geekbench5 tried to open: https://github.com/NixOS/nixpkgs/issues/87990#issuecomment-635540959

the opencl issue don't look related to a library missing https://github.com/NixOS/nixpkgs/issues/94982

do you think it could be an improvement?
