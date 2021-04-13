From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Tue, 13 Apr 2021 08:02:26 +0000
Message-ID: <111487.rc612219711@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r612219711
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/lld/default.nix b/pkgs/development/compilers/llvm/11/lld/default.nix
> @@ -12,15 +13,19 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ llvm libxml2 ];
> +  buildInputs = [ llvm.dev libxml2 ];
>  
> -  outputs = [ "out" "dev" ];
> +  cmakeFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "-DLLVM_TABLEGEN_EXE=${buildPackages.llvm_10}/bin/llvm-tblgen"

Trying to cross compile lld fails with 

```
CMake Error at CMakeLists.txt:42 (message):
  LLVMConfig.cmake not found
```

It looks like the directory emitted by `llvm-config-native --cmakelists` is `${llvm.dev}/lib64/cmake/llvm`, but the cmake files are contained in `${llvm.dev}/lib/cmake/llvm`

(Also, this is referencing `llvm_10` as `llvm/11/lld`).
