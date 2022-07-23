From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdo: 1.9.10 -> 2.0.5 and add eccodes dependency for GRIB files
Date: Sat, 23 Jul 2022 19:13:27 +0000
Message-ID: <167743.rc928155821@nixpkgs.nixlore.dev>
In-Reply-To: <167743.patch.c5c8436ed7c7@nixpkgs.nixlore.dev>
References: <167743@nixpkgs.nixlore.dev> <167743.patch.c5c8436ed7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167743#discussion_r928155821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
> @@ -9,19 +9,19 @@
> [...]
>  
>   # Configure phase
>   configureFlags = [
> -   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}"]
> +   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}" "--with-eccodes=${eccodes}" ]
>     ++ lib.optional (enable_cdi_lib) "--enable-cdi-lib"
>     ++ lib.optional (enable_all_static) "--enable-all-static"
>     ++ lib.optional (enable_cxx) "--enable-cxx";

```suggestion
   ++ lib.optional enable_cdi_lib "--enable-cdi-lib"
   ++ lib.optional enable_all_static "--enable-all-static"
   ++ lib.optional enable_cxx "--enable-cxx";
```
