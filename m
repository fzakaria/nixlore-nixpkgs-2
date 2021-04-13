From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Tue, 13 Apr 2021 04:02:38 +0000
Message-ID: <111487.rc612110939@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r612110939
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
> @@ -19,26 +20,32 @@ let
> [...]
> +      "-DLLVM_CONFIG_PATH=${llvm.dev}/bin/llvm-config${lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "-native"}"
>      ] ++ lib.optionals enableManpages [
>        "-DCLANG_INCLUDE_DOCS=ON"
>        "-DLLVM_ENABLE_SPHINX=ON"
>        "-DSPHINX_OUTPUT_MAN=ON"
>        "-DSPHINX_OUTPUT_HTML=OFF"
>        "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
> +    ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

I noticed a couple of points when testing cross compilation
- `LLVM_CONFIG_PATH` is defined twice.
- These packages refer to `llvm_10` / `llvmPackages_10`, but this is `llvm/11/clang`.

Haven't finished testing yet. I'll comment if I find more things.
