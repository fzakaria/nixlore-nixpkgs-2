From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Sat, 24 Jun 2023 04:38:32 +0000
Message-ID: <235226.rc1240595982@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1240595982
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ] ++ lib.optionals cudaSupport [
> +    (cudatoolkit.override { backendStdenv = stdenv; })
> +  ];
> +
> +  env = {
> +    CUDAHOSTCXX = "${stdenv.cc}/bin/clang";

@NixOS/cuda-maintainers 
In case `backendStdenv = clangStdenv`, it needs to set `CUDAHOSTCXX = ${stdenv.cc}/bin/clang` explicitly.
This is because `-DCUDA_HOST_COMPILER=${backendStdenv.cc}/bin` is set here.
https://github.com/NixOS/nixpkgs/blob/3ae20aa58a6c0d1ca95c9b11f59a2d12eebc511f/pkgs/development/compilers/cudatoolkit/common.nix#L272-L276
Since nvcc looks for gcc by default, it tries to find `clang/bin/gcc` without the CUDAHOSTCXX.
Is it worth setting `-DCUDA_HOST_COMPILER=${lib.getExe backendStdenv.cc.cc}` in cudatoolkit?
