From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 17 Jul 2023 08:26:20 +0000
Message-ID: <235226.rc1265031728@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1240595982@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1240595982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1265031728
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

Sorry, I can't answer this question for sure, but I guess it is the behavior of nvcc.
Looking at CMake's FindCUDAToolkit and other CUDA-related sources, it does not seem to refer specifically to gcc.
I can't find any documentation on this behavior, but JetBrain's CLion page says the following for reference.
https://www.jetbrains.com/help/clion/cuda-projects.html#custom-host-compiler
> For compiling host code, NVCC calls the system's default C++ compiler (gcc/g++ on Linux and cl.exe on Windows).
