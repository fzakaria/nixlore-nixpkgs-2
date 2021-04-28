From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Wed, 28 Apr 2021 20:34:37 +0000
Message-ID: <111487.rc622518562@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r622518562
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intel-graphics-compiler/default.nix b/pkgs/development/compilers/intel-graphics-compiler/default.nix
> @@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
>        ln -s ${clang}/bin/clang $out/
>        ln -s clang $out/clang-${versions.major (getVersion clang)}
>        ln -s ${opencl-clang}/lib/* $out/
> -      ln -s ${clang-unwrapped}/lib/clang/${getVersion clang}/include/opencl-c.h $out/
> +      ln -s ${lib.getLib clang-unwrapped}/lib/clang/${getVersion clang}/include/opencl-c.h $out/

Wouldn't it be better to use `libclang` here / wouldn't this fail to evaluate with `clang-unwrapped = clang-unwrapped-all-outputs.out`?
