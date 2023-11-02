From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Thu, 02 Nov 2023 09:30:04 +0000
Message-ID: <220595.rc1379817373@nixpkgs.nixlore.dev>
In-Reply-To: <220595.patch.b89ce8b48b1b@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev> <220595.patch.b89ce8b48b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#discussion_r1379817373
X-GitHub-Login: ghost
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

Are you sure `targetPackages` is the right thing to use here?

`targetPackages` means `pkgsTargetTarget`, which is the packages which **run on** the `targetPlatform` and emit binaries for the `targetPlatform`.

When you're building a `(build==host)!=target` compiler, its linker will **run on** the `hostPlatform`

But I don't know clang very well so maybe I am misreading the meaning of `-DCLANG_DEFAULT_LINKER`.  @Ericson2314 would know for sure.
