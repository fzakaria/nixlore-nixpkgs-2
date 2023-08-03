From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:02:44 +0000
Message-ID: <246577.rc1283104197@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1282514751@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1282514751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1283104197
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

I removed this per your suggestion. But doing so breaks `pkgs.libcxxabi` (per failing checks marked on the review) Did we both misread this?

Misread:

"The addition is not necessary becuase stdenv.hostPlatform.useLLVM is mutually exclusive with stdenv.isDarwin"

Actual effect / intent:

"All non-darwin platforms gain `-DLIBCXXABI_USE_LLVM_UNWINDER=ON`".

I've reinstated this in cdc598cc33acfcd8ec2de3d35307fe845c62bccc.

(Otherwise they fail with various undefined references to `_Unwind_*` functions: (full list: `_Unwind_DeleteException _Unwind_GetIP _Unwind_GetLanguageSpecificData _Unwind_GetRegionStart _Unwind_RaiseException _Unwind_Resume _Unwind_SetGR _Unwind_SetIP`)
