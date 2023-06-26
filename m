From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 26 Jun 2023 20:25:29 +0000
Message-ID: <235226.rc1242726851@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1240595982@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1240595982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1242726851
X-GitHub-Login: SomeoneSerge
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

Hi! Could you give some more intro on why this needs to be built with clang?

The reason the `backendStdenv` attribute is there is because different cudatoolkit versions support different backend compiler releases (e.g. nvcc from cudatoolkit 11.7 will simply error out when used with gcc12). At the moment we only maintain a table with nvcc-gcc versions compatibility, but in principle one could add llvm as well. The `(cudatoolkit.override { backendStdenv = clangStdenv; })` might work but only accidentally and until nixpkgs bumps the default llvm major version.

> `-DCUDA_HOST_COMPILER=${lib.getExe backendStdenv.cc.cc}`

There are two issues with this line:
1. Both the legacy `CUDA_HOST_COMPILER` and the `CMAKE_CUDA_HOST_COMPILER` map into nvcc's `-ccbin`, which expects a directory. Iirc it'd use `${ccbin}/cc` or `${ccbin}/cxx` as the actual compiler. I don't remember exactly, but I think `CUDAHOSTCXX` works the same
2. The un-wrapped `backendStdenv.cc.cc` (opposed to `backendStdenv.cc`) is something you probably don't want to use. E.g. `cudaPackages_11.backendStdenv.cc.cc` is gcc11 and it links its artifacts to gcc11's libstdc++, which won't work with the rest of nixpkgs. Similarly, if you were using clang, you'd need to wrap it so that it would link gcc's `libstdc++` instead of llvm's `libcxx`. I'm sorry about this mess, there's an open issue tracking this here: https://github.com/NixOS/nixpkgs/issues/226165
