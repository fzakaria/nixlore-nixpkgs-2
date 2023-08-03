From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:25:35 +0000
Message-ID: <246577.rc1283129331@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1282514751@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1282514751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1283129331
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CXX_COMPILER_WORKS=ON"
>    ] ++ lib.optionals (stdenv.hostPlatform.useLLVM or false) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

Oh, hmm, it seems nix-diff doesn't show environment comparisons by default. I've added `-DCMAKE_EXE_LINKER_FLAGS=-nostdlib -DCMAKE_SHARED_LINKER_FLAGS=-nostdlib`; previously compiler-rt cmake was supplying `-lgcc_s` in order to acquire the unwind symbols, but that's not happening if `-nostdlib` is passed, so I need to change the condition to `((stdenv.hostPlatform.useLLVM or false) || stdenv.isDarwin)`, or leave the darwin bootstrap alone and put the condition in with the other `(stdenv.hostPlatform.useLLVM or false)` parts.
