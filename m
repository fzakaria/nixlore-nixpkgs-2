From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Thu, 02 Nov 2023 14:43:07 +0000
Message-ID: <220595.rc1380259915@nixpkgs.nixlore.dev>
In-Reply-To: <220595.rc1379817373@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev> <220595.rc1379817373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#discussion_r1380259915
X-GitHub-Login: SharzyL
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

This might look suprising. Yes `targetPackages` is the packages that run on targetPlatform and emit binaries for the targetPlatform, but `targetPackages.stdenv` is something else. It is the environment that produces `targetPackages`. Now that `targetPackages` is the cross packages, `targetPackages.stdenv.cc.bintools` is the bintools that runs on host platform and emit target platform binaries.
