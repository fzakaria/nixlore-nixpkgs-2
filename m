From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Mon, 04 Jul 2022 10:50:50 +0000
Message-ID: <180015.rc912881535@nixpkgs.nixlore.dev>
In-Reply-To: <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r912881535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -15,22 +15,16 @@ assert blas.implementation == "openblas" && lapack.implementation == "openblas";
> [...]
> -  # clang fails to compile intermediate code because
> -  # of unused "--gcc-toolchain" option
> -  postPatch = ''
> -    sed -i "s/-Werror//" src/CMakeLists.txt
> -  '';
> -
> -  cmakeFlags = [ "-DWARNINGS_AS_ERRORS=OFF" "-DWITH_PYTHON_BINDINGS=OFF" ];
> +  cmakeFlags = [ "-DWARNINGS_AS_ERRORS=OFF" "-DWITH_PYTHON_BINDINGS=OFF" "-DTARGET_WEBASSEMBLY=OFF" ];

```suggestion
  cmakeFlags = [
    "-DWARNINGS_AS_ERRORS=OFF"
    "-DWITH_PYTHON_BINDINGS=OFF"
    "-DTARGET_WEBASSEMBLY=OFF"
  ];
```
