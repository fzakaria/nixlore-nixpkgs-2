From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Thu, 02 Nov 2023 10:01:10 +0000
Message-ID: <220595.rc1379857507@nixpkgs.nixlore.dev>
In-Reply-To: <220595.rc1379817373@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev> <220595.rc1379817373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#discussion_r1379857507
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/clang/default.nix b/pkgs/development/compilers/llvm/10/clang/default.nix
> @@ -37,6 +38,8 @@ let
>      ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>        "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
>        "-DCLANG_TABLEGEN=${buildLlvmTools.libclang.dev}/bin/clang-tblgen"
> +    ] ++ lib.optionals (stdenv.hostPlatform != stdenv.targetPlatform) [
> +      "-DCLANG_DEFAULT_LINKER=${targetPackages.stdenv.cc.bintools}/bin/${stdenv.targetPlatform.config}-ld"

Yep, I agree with @amjoseph-nixpkgs here.

I would expect rather `pkgsBuildTarget` to be used here, but maybe there's some splicing surprises… ?
