From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 27 Jun 2023 14:15:48 +0000
Message-ID: <235226.rc1243826024@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1240595982@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1240595982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1243826024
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

@SomeoneSerge san, Thanks for the clarification.
I need clang12+ to build this catboost and can't build it with GCC.
ref: https://catboost.ai/en/docs/installation/build-environment-setup-for-cmake#compilers,-linkers-and-related-tools
I understand the role of backendStdenv, and even if accidentally, I should fix the clang version here.

> Both the legacy CUDA_HOST_COMPILER and the CMAKE_CUDA_HOST_COMPILER map into nvcc's -ccbin, which expects a directory. Iirc it'd use ${ccbin}/cc or ${ccbin}/cxx as the actual compiler. I don't remember exactly, but I think CUDAHOSTCXX works the same

Yes, `-ccbin` expects a directory, but the [documentation](https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/index.html#compiler-bindir-directory-ccbin) says it is possible to specify an executable.
The `backendStdenv=clangStdenv` case is a problem because it tries to run `${ccbin}/gcc` instead of `${ccbin}/cc` as mentioned above.
In fact, building this PR change without CUDAHOSTCXX fails.

> The un-wrapped backendStdenv.cc.cc (opposed to backendStdenv.cc) is something you probably don't want to use. E.g. cudaPackages_11.backendStdenv.cc.cc is gcc11 and it links its artifacts to gcc11's libstdc++, which won't work with the rest of nixpkgs. Similarly, if you were using clang, you'd need to wrap it so that it would link gcc's libstdc++ instead of llvm's libcxx. I'm sorry about this mess, there's an open issue tracking this here: cudaPackages: extend cc-wrapper and rewrite cudaStdenv to properly solve libstdc++ issues 

Thanks for letting me know about the cc-wrapper issue.
I will change it to link libstdc++.
