From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 14:13:28 +0000
Message-ID: <108562.rc552649236@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552649236
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -58,7 +60,26 @@
> [...]
> +    gfortran = pkgs.gfortran;
> +    autoreconfHook = pkgs.autoreconfHook;
> +    python3 = pkgs.python3;
> +    python3Packages = pkgs.python3Packages;
> +    jdk = jdk;
> +    gnuplot = pkgs.gnuplot;
> +    texinfo = pkgs.texinfo;
> +    nettle = pkgs.nettle;

I think that part of the current merge conflict should be further resolved, by using here:

```nix
  inherit (octave) blas lapack qrupdate arpack suitesparse
```

So that the correct deps will be used - those that octave uses. See [`67888e5` (#106586)](https://github.com/NixOS/nixpkgs/pull/106586/commits/67888e5bac96c151eb9920ddde1759bf37b328fb).
