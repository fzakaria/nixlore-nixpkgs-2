From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Fri, 17 May 2024 17:36:43 +0000
Message-ID: <246577.rc1605358843@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1600650238@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1600650238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1605358843
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxxabi/default.nix b/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
> @@ -68,6 +68,13 @@ stdenv.mkDerivation rec {
> [...]
>      "-DLIBCXXABI_USE_LLVM_UNWINDER=ON"
> +  ] ++ lib.optionals ((stdenv.hostPlatform.useLLVM or false) ||
> +                      (stdenv.hostPlatform.isDarwin && enableShared)) [
> +    # libcxxabi's CMake looks as though it treats -nostdlib++ as implying -nostdlib,
> +    # but that does not appear to be the case for example when building
> +    # pkgsLLVM.libcxxabi (which uses clangNoCompilerRtWithLibc).
> +    "-DCMAKE_EXE_LINKER_FLAGS=-nostdlib"
> +    "-DCMAKE_SHARED_LINKER_FLAGS=-nostdlib"

@pwaller: I think it's (1); see: https://github.com/NixOS/nixpkgs/pull/311836/commits/c84a96bd96ae719a6f9b679e84424c86dbf4b6cf from #311836
