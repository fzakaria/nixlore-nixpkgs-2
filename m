From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 22:16:14 +0000
Message-ID: <171656.rc866353804@nixpkgs.nixlore.dev>
In-Reply-To: <171656.patch.5966baddb7bb@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.patch.5966baddb7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866353804
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -4,29 +4,42 @@
> [...]
>      "-DLLVM_INCLUDE_TESTS=ON"
> +    "-DLLVM_DIR=${llvm_11.dev}"
> +    "-DBUILD_SHARED_LIBS=YES"
> +    "-DLLVM_SPIRV_BUILD_EXTERNAL=YES"
>    ];
>  
> +  prePatch = ''
> +    substituteInPlace ./test/CMakeLists.txt \

This is not necessary when `lit` is not fixed and `doCheck=false`
