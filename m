From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Mon, 04 Oct 2021 11:56:18 +0000
Message-ID: <107056.rc721291583@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.72a434112994@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.72a434112994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r721291583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -28,28 +32,36 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  configureFlags = []
> -    ++ optional cpp "--enable-cxx"
> -    ++ optional (gfortran != null) "--enable-fortran"
> -    ++ optional (szip != null) "--with-szlib=${szip}"
> -    ++ optionals mpiSupport ["--enable-parallel" "CC=${mpi}/bin/mpicc"]
> +  configureFlags = [ ]
> +    ++ optional cppSupport "--enable-cxx"

```suggestion
  configureFlags = optional cppSupport "--enable-cxx"
```
