From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:33:50 +0000
Message-ID: <224848.rc1158933810@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158933810
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cudatoolkit
> +    cuda_cudart
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit}"
> +    "-DLIBCUDA_LIBRARY_DIR=${libcudaDir}"
> +    "-DCUDA_LIB=${libcudaDir}/libcuda.so"

Ok, so upstream is trying to locate `libcuda.so` at build time. They really shouldn't be doing that, but since they do, we can temporarily give them a fake `libcuda.so`, a so called "stub library":

```
    "-DCUDA_LIB=${cuda_cudart}/lib/stubs/libcuda.so"
```

Once the build is finished, nix will prepend `/run/opengl-driver/lib` to the libraries' Runpaths, so that `/run/opengl-driver/lib` will take priority over the stub.
