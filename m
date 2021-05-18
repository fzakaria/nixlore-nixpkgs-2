From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.compiler-rt: fix build on x86_64-darwin
Date: Tue, 18 May 2021 15:54:35 +0000
Message-ID: <123524.rc634519755@nixpkgs.nixlore.dev>
In-Reply-To: <123524.rc634516174@nixpkgs.nixlore.dev>
References: <123524@nixpkgs.nixlore.dev> <123524.rc634516174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123524#discussion_r634519755
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -25,19 +25,20 @@ stdenv.mkDerivation {
>      "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
>      "-DCMAKE_C_COMPILER_TARGET=${stdenv.hostPlatform.config}"
>      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
> -  ] ++ lib.optionals (useLLVM || isDarwin || bareMetal || isMusl) [
> +  ] ++ lib.optionals (useLLVM || bareMetal || isMusl ||
> +                      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) [

Won’t this disable the sanitizers on some platforms where they work, notably x86_64-darwin?
