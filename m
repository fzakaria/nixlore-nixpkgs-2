From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 18:46:03 +0000
Message-ID: <108562.rc553514858@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553391142@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553391142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553514858
X-GitHub-Login: ravenjoad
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

See https://github.com/NixOS/nixpkgs/pull/108562/commits/b58f29416eee44575e039d463c7cb665555416e9
