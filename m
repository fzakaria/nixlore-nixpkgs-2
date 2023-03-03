From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:59:34 +0000
Message-ID: <218265.rc1123980149@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123980149
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -151,9 +150,31 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://cmake.org/cmake/help/latest/envvar/CUDAHOSTCXX.html
> +    # https://cmake.org/cmake/help/latest/variable/CMAKE_CUDA_HOST_COMPILER.html
> +
> +    # For non-CMake projects:
> +    # FIXME: results in "incompatible redefinition" warnings ...but we keep
> +    # both this and cmake variables until we come up with a more general
> +    # solution
> +    # https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/index.html#compiler-bindir-directory-ccbin

can we move these to nix comments to keep them from affecting the drv hash? maybe like

```nix
''
lots of stuff
'' + 
# comment
''
rest of stuff
''
```
