From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] geekbench{4,5}: use autoPatchelfHook and do not hardcode CUDA lib, geekbench6: init at 6.0.1
Date: Sat, 11 Mar 2023 09:44:36 +0000
Message-ID: <220554.rc1133061074@nixpkgs.nixlore.dev>
In-Reply-To: <220554.rc1133047410@nixpkgs.nixlore.dev>
References: <220554@nixpkgs.nixlore.dev> <220554.rc1133047410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220554#discussion_r1133061074
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/geekbench/4.nix b/pkgs/tools/misc/geekbench/4.nix
> @@ -12,23 +19,21 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/bin
> +    cp -r geekbench.plar geekbench4 geekbench_x86_64 $out/bin
>  
>      for f in geekbench4 geekbench_x86_64 ; do
> -      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) $out/bin/$f
> -      wrapProgram $out/bin/$f --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}:$out/lib/"
> +      wrapProgram $out/bin/$f \
> +        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ ocl-icd vulkan-loader ]}:/run/opengl-driver/lib"

Then at least we can use `addOpenGLRunpath.driverLink` instead of hardcoding `/run/opengl-driver`? The path is subject to change due to https://github.com/NixOS/rfcs/pull/121
