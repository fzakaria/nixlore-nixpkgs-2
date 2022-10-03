From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Mon, 03 Oct 2022 11:08:35 +0000
Message-ID: <181764.rc985660324@nixpkgs.nixlore.dev>
In-Reply-To: <181764.patch.716a31527a07@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev> <181764.patch.716a31527a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r985660324
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/compiler-rt/default.nix b/pkgs/development/compilers/llvm/10/compiler-rt/default.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation {
>      "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
>      "-DCMAKE_C_COMPILER_TARGET=${stdenv.hostPlatform.config}"
>      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
> +  ] ++ lib.optionals (haveLibc && !isMusl) [

Why is musl different from glibc here?
