From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Thu, 07 Oct 2021 19:14:52 +0000
Message-ID: <107056.rc724462338@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc721652500@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc721652500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r724462338
X-GitHub-Login: doronbehar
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

OK I see. It'd be nice to add the logic of:

>   * Default to the v1.10 specification in `hdf5` when `enableMPI` (currently used)

To netcdf. Indeed there's no need for another `enableNetcdfMpi` flag. I'm also convinced that even if that logic is there, it's nice to have the `*-forced` arguments for easy overriding just dependencies without `overrideAttrs`.
