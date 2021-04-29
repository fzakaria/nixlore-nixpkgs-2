From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Thu, 29 Apr 2021 19:21:08 +0000
Message-ID: <111487.rc623326768@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623326768
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/9/lldb/default.nix b/pkgs/development/compilers/llvm/9/lldb/default.nix
> @@ -44,11 +47,17 @@ stdenv.mkDerivation rec {
>    hardeningDisable = [ "format" ];
>  
>    cmakeFlags = [
> -    "-DLLDB_CODESIGN_IDENTITY=" # codesigning makes nondeterministic
> -    "-DClang_DIR=${clang-unwrapped}/lib/cmake"
> +    "-DLLDB_INCLUDE_TESTS=${if doCheck then "YES" else "NO"}"
> +    "-DClang_DIR=${clang-unwrapped.dev}/lib/cmake"

`libclang`?
