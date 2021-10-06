From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Wed, 06 Oct 2021 08:24:11 +0000
Message-ID: <107056.rc723001235@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc721652500@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc721652500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r723001235
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +, enableHDF4 ? true
> +, hdf4
> +  # netcdf with mpiSupport=true
> +  # depends on hdf5 with usev110Api=true
> +  # If you want them all,
> +  # uncouple the hdf5 used by gnudatalanguage and that used by netcdf
> +  # by overriding `hdf5-forced` and `netcdf-forced`.
> +  # Do so at your own risk.

The package `netcdf` relies on the dependent `hdf4` to decide if `mpiSupport` should be enabled and which `mpi` package to use.

Both HDF5 and NetCDF are file formats. As far as I know, there are different version of HDF5 specifications (the API Specification). The current version is v1.12, but some programs still require the v1.10 specification.

For some reason, when mpiSupport is specified in the `hdf5` dependency of `netcdf`, `netcdf` will require a `hdf5` package default to the v1.10 specification.

Some options that I have thought of so far:
*   Disable `mpiSupport` in `hdf5` by default
*   Default to the v1.10 specification in `hdf5` when `enableMPI` (currently used)
*   Feed `netcdf` with a specifically overridden `hdf5` with `mpiSupport=false`
*   Feed `netcdf` with a specifically overridden `hdf5` with `usev110Api=true`
