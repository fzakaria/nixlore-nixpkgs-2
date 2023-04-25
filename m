From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Tue, 25 Apr 2023 16:19:32 +0000
Message-ID: <226145.rc1176755968@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1176755968
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -208,14 +208,17 @@ in let
> [...]
>        cc = tools.clang-unwrapped;
>        libcxx = targetLlvmLibraries.libcxx;
>        bintools = bintools';
>        extraPackages = [
>          libcxx.cxxabi
>          targetLlvmLibraries.compiler-rt
> -      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
> +      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isUefi) [

If we're gating the wrapped CC with libc/libcxx/compiler-rt/libunwind on having `libc != null`, I think this isn't needed anymore for the UEFI targets?
