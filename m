From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Wed, 28 Apr 2021 21:47:35 +0000
Message-ID: <111487.rc622587966@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r622587966
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/lldb/default.nix b/pkgs/development/compilers/llvm/10/lldb/default.nix
> @@ -46,8 +49,9 @@ stdenv.mkDerivation (rec {
>    hardeningDisable = [ "format" ];
>  
>    cmakeFlags = [
> +    "-DLLDB_INCLUDE_TESTS=${if doCheck then "YES" else "NO"}"
>      "-DLLVM_ENABLE_RTTI=OFF"
> -    "-DClang_DIR=${clang-unwrapped}/lib/cmake"
> +    "-DClang_DIR=${clang-unwrapped.dev}/lib/cmake"

Wouldn't that be `libclang`?
