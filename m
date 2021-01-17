From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 17 Jan 2021 01:56:14 +0000
Message-ID: <108562.rc559064410@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558592133@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558592133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r559064410
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,269 @@
> [...]
> +
> +    doctest = callPackage ../development/octave-modules/doctest { };
> +
> +    econometrics = callPackage ../development/octave-modules/econometrics { };
> +
> +    fem-fenics = callPackage ../development/octave-modules/fem-fenics {
> +      # I am still not super sure about this
> +      dolfin = python.pkgs.fenics;

The comment was meant more as a reminder for me. When searching through nixpkgs, I noticed that there is no other package that provides `dolfin`. However, it *is* used by python's `fenics` package, which provides python bindings to `fenics`. When I build `python3.pkgs.fenics`, I **do** end up with a derivation and output of `dolfin` which contains the required `dolfin.h` header, but I have no way to get to them.

So right now, the problem is that the only way to access `dolfin` is through the python package, and I cannot access `dolfin` directly.
