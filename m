From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 15:16:40 +0000
Message-ID: <108562.rc553391142@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553391142
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -93,6 +97,16 @@ let
> [...]
>      null
>    ;
> +
> +  octavePackages = import ../../../top-level/octave-packages.nix {
> +    inherit pkgs;
> +    inherit (pkgs) lib stdenv fetchurl newScope;
> +    octave = self;
> +    inherit blas lapack gfortran python texinfo gnuplot;

You do use the same deps as octave here, but not accurately. Notice the difference between for example `blas` and `blas'`. I think it'd be best to not pass so many values here, and pass only `octave = self`, and put inherit the deps in the `callPackage` definition in `octave-packages.nix`, as explained in previous comment.
