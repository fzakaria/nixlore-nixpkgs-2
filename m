From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blas,lapack: amend libblas, libcblas, liblapack, liblapacke for darwin with mkl
Date: Wed, 13 Apr 2022 18:09:57 +0000
Message-ID: <168373.rc849762871@nixpkgs.nixlore.dev>
In-Reply-To: <168373.r941368354@nixpkgs.nixlore.dev>
References: <168373@nixpkgs.nixlore.dev> <168373.r941368354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168373#discussion_r849762871
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -65,7 +65,11 @@ stdenv.mkDerivation {
>    installPhase = (''
>    mkdir -p $out/lib $dev/include $dev/lib/pkgconfig
>  
> -  libblas="${lib.getLib blasProvider'}/lib/libblas${canonicalExtension}"
> +  if [ "${builtins.toString stdenv.hostPlatform.isDarwin}" == "1" ] && [ "${blasImplementation}" == "mkl" ]; then

This is the way we usually write these conditionals in Nixpkgs:

```suggestion
  if [ -n "${builtins.toString stdenv.hostPlatform.isDarwin}" ] && [ "${blasImplementation}" == "mkl" ]; then
```
