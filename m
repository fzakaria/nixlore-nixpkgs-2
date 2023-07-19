From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Wed, 19 Jul 2023 22:11:24 +0000
Message-ID: <233581.rc1268729922@nixpkgs.nixlore.dev>
In-Reply-To: <233581.rc1268614121@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.rc1268614121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1268729922
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/extension.nix b/pkgs/development/compilers/cudatoolkit/extension.nix
> @@ -38,10 +38,42 @@ final: prev: let
> [...]
> +          substitutions.ccRoot = "${backendStdenv.cc}";
> +
> +          # Required in addition to ccRoot as otherwise bin/gcc is looked up
> +          # when building CMakeCUDACompilerId.cu
> +          substitutions.ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
> +
> +          # Required by cmake's enable_language(CUDA) to build a test program
> +          substitutions.cudartRoot = prev.lib.getDev (final.cuda_cudart or final.cudatoolkit);

Whelp, I broke it. Cudatoolkit uses this hook, so for cudaPackages_10_1 it's infinite recursion
