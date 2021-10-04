From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Mon, 04 Oct 2021 19:24:35 +0000
Message-ID: <107056.rc721652500@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r721652500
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

Why is this risky? If it's not risky but you wish to not support it officially in the expression, perhaps it'd be nice to make it easy to do so with a new flag:

```nix
# A comment explaining it's not supported or whatever
, enableNetcdfMpi ? false
```
