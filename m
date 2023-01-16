From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 12:52:18 +0000
Message-ID: <206995.rc1071207670@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071207670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -164,11 +213,14 @@ in buildPythonPackage rec {
> [...]
>  
>    buildInputs = [ blas blas.provider pybind11 ]
>      ++ lib.optionals stdenv.isLinux [ linuxHeaders_5_19 ] # TMP: avoid "flexible array member" errors for now
> -    ++ lib.optionals cudaSupport [ cudnn magma nccl ]
> +    ++ lib.optionals cudaSupport [ cudnn nccl ]
> +    ++ lib.optionals rocmSupport [ openmp ]
> +    ++ lib.optionals (cudaSupport || rocmSupport) [ magma ]
>      ++ lib.optionals stdenv.isLinux [ numactl ]

```suggestion
    ++ lib.optional rocmSupport openmp
    ++ lib.optional (cudaSupport || rocmSupport) magma
    ++ lib.optional stdenv.isLinux numactl
```
