From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Thu, 29 Apr 2021 19:47:18 +0000
Message-ID: <111487.rc623351903@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623351903
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/lldb/default.nix b/pkgs/development/compilers/llvm/8/lldb/default.nix
> @@ -14,40 +14,60 @@
> [...]
> -    sed -i 's,".*ClangConfig.cmake","${clang-unwrapped}/lib/cmake/clang/ClangConfig.cmake",' \
> +    sed -i 's,".*ClangConfig.cmake","${clang-unwrapped.dev}/lib/cmake/clang/ClangConfig.cmake",' \
>        cmake/modules/LLDBStandalone.cmake
> -    sed -i 's,".*tools/clang/include","${clang-unwrapped}/include",' \
> +    sed -i 's,".*tools/clang/include","${clang-unwrapped.dev}/include",' \
>        cmake/modules/LLDBStandalone.cmake
> -    sed -i 's,"$.LLVM_LIBRARY_DIR.",${llvm}/lib ${clang-unwrapped}/lib,' \
> +    sed -i 's,"$.LLVM_LIBRARY_DIR.",${llvm.lib}/lib ${clang-unwrapped.lib}/lib,' \

`libclang`?
