From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 16 Oct 2021 18:03:35 +0000
Message-ID: <107056.rc730294252@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc721656173@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc721656173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r730294252
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
> @@ -44,8 +46,11 @@ in stdenv.mkDerivation rec {
>    buildInputs = [ hdf5 curl mpi ];
>  
>    passthru = {
> -    mpiSupport = mpiSupport;
> -    inherit mpi;
> +    inherit (hdf5) zlib;

@ShamrockLee if this `zlib` `passthru` is redundant, please remove it. Besides that everything is ready to merge for as far as I can see.
