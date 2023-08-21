From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_15: fix build!=(host==target) cross compilation
Date: Mon, 21 Aug 2023 16:53:51 +0000
Message-ID: <226551.rc1300386564@nixpkgs.nixlore.dev>
In-Reply-To: <226551.patch.77c704adf2cc@nixpkgs.nixlore.dev>
References: <226551@nixpkgs.nixlore.dev> <226551.patch.77c704adf2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226551#discussion_r1300386564
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
> @@ -36,9 +36,14 @@ let
>        "-DSPHINX_OUTPUT_MAN=ON"
>        "-DSPHINX_OUTPUT_HTML=OFF"
>        "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
> -    ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [

Broke `pkgsCross.musl64.llvmPackages_16.clang.cc`  and (presumably, not built) `pkgsStatic.llvmPackages_16.clang.cc` (15 too)

```
       > cd /build/clang-src-16.0.6/clang/build && clang-tblgen -gen-clang-diags-defs -clang-component=Serialization -I /build/clang-src-16.0.6/clang/include/clang/Basic -I/build/clang-src-16.0.6/clang/include -I/build/clang-src-16.0.6/clang/build/include -I/nix/store/0jp04rmkq2b25qqar9y6nm0z3dzmziib-llvm-x86_64-unknown-linux-musl-16.0.6-dev/include /build/clang-src-16.0.6/clang/include/clang/Basic/Diagnostic.td --write-if-changed -o include/clang/Basic/DiagnosticSerializationKinds.inc -d include/clang/Basic/DiagnosticSerializationKinds.inc.d
       > /bin/sh: clang-tblgen: not found
```
