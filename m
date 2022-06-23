From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 13:07:56 +0000
Message-ID: <178397.rc905000884@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904997016@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904997016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r905000884
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/generic.nix b/pkgs/development/libraries/science/math/tensorrt/generic.nix
> @@ -0,0 +1,65 @@
> [...]
> +    install -D --target-directory="$out/bin" targets/x86_64-linux-gnu/bin/trtexec
> +  '';
> +
> +  # Make sure the shared-object files within this package can find each other at
> +  # runtime.
> +  postFixup = ''
> +    echo 'Patching RPATH of libnvinfer libs'
> +    patchelf --debug --add-rpath '$ORIGIN' \

Example of a resulting header:

```bash
❯ nix-build with-cuda.nix -A cudaPackages.tensorrt
/nix/store/1aksdlf68wx6rj9xp3rfnsmiidd30y8n-cudatoolkit-11.6-tensorrt-8.4.0.6
❯ patchelf --print-rpath result/lib/libnvinfer.so.8.4.0
/run/opengl-driver/lib:/nix/store/1aksdlf68wx6rj9xp3rfnsmiidd30y8n-cudatoolkit-11.6-tensorrt-8.4.0.6/lib:/nix/store/wk3xam5pd0a0jwirggg5zpbjzw8zzaf3-gcc-11.3.0-lib/lib
❯ patchelf --print-needed result/lib/libnvinfer.so.8.4.0
libnvinfer.so
librt.so.1
libdl.so.2
libstdc++.so.6
libm.so.6
libgcc_s.so.1
libc.so.6
ld-linux-x86-64.so.2
```

I'm not sure what effects any particular ordering of the list may have, but this passes your test:

```bash
❯ python3 -c 'import tensorrt; assert tensorrt.Builder(tensorrt.Logger())'
```
