From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geekbench: 5.4.6 -> 6.0.1
Date: Fri, 10 Mar 2023 18:22:49 +0000
Message-ID: <220517.rc1132728070@nixpkgs.nixlore.dev>
In-Reply-To: <220517.patch.e873607c120d@nixpkgs.nixlore.dev>
References: <220517@nixpkgs.nixlore.dev> <220517.patch.e873607c120d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220517#discussion_r1132728070
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/geekbench/6.nix b/pkgs/tools/misc/geekbench/6.nix
> @@ -0,0 +1,42 @@
> [...]
> +    ln -s ${ocl-icd}/lib/libOpenCL.so.1 $out/lib/
> +    ln -s ${vulkan-loader}/lib/libvulkan.so $out/lib/
> +    ln -s ${vulkan-loader}/lib/libvulkan.so.1 $out/lib/
> +
> +    for f in geekbench6 geekbench_x86_64 geekbench_avx2; do
> +      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) $out/bin/$f
> +      wrapProgram $out/bin/$f --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}:$out/lib/"
> +    done

Doesn't `autoPatchelfHook` works instead? I think you wouldn't even need to `wrapProgram` with `LD_LIBRARY_PATH`.
