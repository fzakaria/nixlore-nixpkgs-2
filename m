From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Fri, 14 Jul 2023 03:19:25 +0000
Message-ID: <233581.rc1263249473@nixpkgs.nixlore.dev>
In-Reply-To: <233581.r1529535255@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.r1529535255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1263249473
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-paths-hook.sh b/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-paths-hook.sh
> @@ -0,0 +1,66 @@
> [...]
> +    # Downstream packages can override these, because NVCC
> +    # uses the last --compiler-bindir it gets on the command line.
> +    # FIXME: this results in "incompatible redefinition" warnings.
> +    # https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/index.html#compiler-bindir-directory-ccbin
> +    # NOTE: We unconditionally set -Xfatbin=-compress-all, which reduces the size of the
> +    #   compiled binaries. If binaries grow over 2GB, they will fail to link. This is a problem
> +    #   for us, as the default set of CUDA capabilities we build can regularly cause this to
> +    #   occur (for example, with Magma).

```suggestion
```

You copied the comment farther down so it's unneeded here.
