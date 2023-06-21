From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm 15, 16: add zstd support
Date: Wed, 21 Jun 2023 14:58:14 +0000
Message-ID: <238866.rc1237152090@nixpkgs.nixlore.dev>
In-Reply-To: <238866.r1490967629@nixpkgs.nixlore.dev>
References: <238866@nixpkgs.nixlore.dev> <238866.r1490967629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238866#discussion_r1237152090
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
> @@ -329,6 +331,8 @@ in stdenv.mkDerivation (rec {
>      # file and doesn't link zlib as well.
>      # https://github.com/ClangBuiltLinux/tc-build/issues/150#issuecomment-845418812
>      "-DLLVM_ENABLE_LIBXML2=OFF"
> +  ] ++ optionals enableZstd [
> +    "-DLLVM_PREFER_STATIC_ZSTD=${toString stdenv.hostPlatform.isStatic}"

As noted, the `LLVM_USE_STATIC_ZSTD` change was backported to LLVM 15: https://github.com/llvm/llvm-project/commit/4bd3f3759259548e159aeba5c76efb9a0864e6fa

```suggestion
    # We can use this option to make llvm to use static version of zstd.
    #
    # This option was backported to LLVM 15: https://github.com/llvm/llvm-project/commit/4bd3f3759259548e159aeba5c76efb9a0864e6fa
    "-DLLVM_USE_STATIC_ZSTD=${toString stdenv.hostPlatform.isStatic}"
```
