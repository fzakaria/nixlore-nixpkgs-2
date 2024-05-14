From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 14 May 2024 21:10:13 +0000
Message-ID: <246577.rc1600650238@nixpkgs.nixlore.dev>
In-Reply-To: <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1600650238
X-GitHub-Login: Ericson2314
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

What is the reason for this? I would think we *do* wanna link libc but *don't* want to link (an already-existing) C++ standard library implementation. `-nostdlib++` without `-nostdlib` therefore seems correct to me.
