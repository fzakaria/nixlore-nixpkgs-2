From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 22:29:58 +0000
Message-ID: <171656.rc866360014@nixpkgs.nixlore.dev>
In-Reply-To: <171656.rc866317097@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.rc866317097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866360014
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -4,29 +4,42 @@
> [...]
> +    "-DBUILD_SHARED_LIBS=YES"
> +    "-DLLVM_SPIRV_BUILD_EXTERNAL=YES"
>    ];
>  
> +  prePatch = ''
> +    substituteInPlace ./test/CMakeLists.txt \
> +      --replace 'SPIRV-Tools' 'SPIRV-Tools-shared'
> +  '';

This is copy&paste from https://github.com/calbrecht/f4s-fixups/blob/main/flake.nix#L126, i had the `lit` tool fixed and tests running until i noticed `clinfo` was segfaulting. Then i discovered that `spirv-llvm-translator` needs to be build with `-DBUILD_SHARED_LIBS=YES` and afterwards the tests were failing again because `lit` was unable to find the `libLLVMSPIRVLib.so.11` so i gave up on that.
