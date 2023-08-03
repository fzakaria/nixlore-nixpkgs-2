From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:57:08 +0000
Message-ID: <246577.rc1283165752@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1282514751@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1282514751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1283165752
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CXX_COMPILER_WORKS=ON"
>    ] ++ lib.optionals (stdenv.hostPlatform.useLLVM or false) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

I assumed the unwinding stuff was only needed in the `useLLVM` case. It looks like you’ve fixed that though with d72b64d. Should the check for Darwin be `stdenv.hostPlatform.isDarwin`? Otherwise, it looks reasonable to me.

One note about the Darwin bootstrap: it needs to support LLVM 11–16. The intent is it’s no longer tied to a specific version of LLVM to make updates easier in the future.
