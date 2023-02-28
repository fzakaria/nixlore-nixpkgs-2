From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 00:55:16 +0000
Message-ID: <218265.rc1119465683@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119465683
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -299,9 +302,21 @@ let
> [...]
> +    # 2. Normal C++ files should be compiled with the same toolchain,
> +    #    since otherwise we sometimes get "`GLIBCXX_3.4.30' not found"
> +    #    at runtime.
>      GCC_HOST_COMPILER_PREFIX = lib.optionalString cudaSupport "${cudatoolkit_cc_joined}/bin";
> -    GCC_HOST_COMPILER_PATH = lib.optionalString cudaSupport "${cudatoolkit_cc_joined}/bin/gcc";
> -    TF_CUDA_COMPUTE_CAPABILITIES = builtins.concatStringsSep "," cudaFlags.cudaRealArches;
> +    GCC_HOST_COMPILER_PATH = lib.optionalString cudaSupport "${cudatoolkit_cc_joined}/bin/cc";
> +    HOST_C_COMPILER = lib.optionalString cudaSupport "${cudatoolkit_cc_joined}/bin/cc";

Alternative: override `buildPythonPackage`'s `stdenv`, as in https://github.com/SomeoneSerge/nixpkgs/commit/cc4f01552c2dca50b452170df2770edb71148555

I'd rather keep this for later because it seems like a potentially big change (although tensorflow does build in that branch)
