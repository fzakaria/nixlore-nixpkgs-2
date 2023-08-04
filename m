From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Fri, 04 Aug 2023 02:54:26 +0000
Message-ID: <246577.rc1283922277@nixpkgs.nixlore.dev>
In-Reply-To: <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1283922277
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
> @@ -68,6 +68,12 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optionals (stdenv.hostPlatform.useLLVM or false) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
>      "-DLIBCXXABI_USE_LLVM_UNWINDER=ON"
> +  ] ++ lib.optionals ((stdenv.hostPlatform.useLLVM or false) || stdenv.hostPlatform.isDarwin) [

I opened #247066 to fix pkgsStatic on Darwin with LLVM 16. `enableShared` needs to be added to the condition here, or the static libc++abi will fail to build once this is merged.

```suggestion
  ] ++ lib.optionals ((stdenv.hostPlatform.useLLVM or false) || (stdenv.hostPlatform.isDarwin && enableShared)) [
```
