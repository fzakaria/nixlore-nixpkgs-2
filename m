From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 05:32:05 +0000
Message-ID: <111487.rc623621623@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc622518562@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc622518562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623621623
X-GitHub-Login: Ericson2314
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

Good idea!
