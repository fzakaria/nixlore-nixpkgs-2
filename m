From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Sun, 18 Apr 2021 07:58:49 +0000
Message-ID: <111487.rc615359685@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc612219711@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc612219711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r615359685
X-GitHub-Login: Ericson2314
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

Mmm, we should set `LLVM_LIBDIR_SUFFIX` and friends to be the empty string for that.

I wonder also if anything is looking up `ClangConfig.cmake`, because we could have problems with that being expected to be in `$out`.
