From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 02 Aug 2023 08:51:27 +0000
Message-ID: <240498.rc1281601430@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1281601430
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/hooks/nvcc-setup-hook.sh b/pkgs/development/compilers/cudatoolkit/hooks/nvcc-setup-hook.sh
> @@ -2,4 +2,4 @@
>  
>  # CMake's enable_language(CUDA) runs a compiler test and it doesn't account for
>  # CUDAToolkit_ROOT. We have to help it locate libcudart
> -export NVCC_APPEND_FLAGS+=" -L@cudartRoot@/lib -I@cudartRoot@/include"
> +export NVCC_APPEND_FLAGS+=" -L@cudartRootLib@/lib -L@cudartRootStatic@/lib -I@cudartRootInclude@/include"

In future we maybe should find a way to locate the cudart from buildInputs using setup hooks rather than using template rendering?.. The current set up pushes static outputs into build closure regardless of whether it's used. Outside the PR scope though
