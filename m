From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 21:58:27 +0000
Message-ID: <108562.rc561334422@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc561298823@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc561298823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561334422
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,261 @@
> [...]
> +
> +    econometrics = callPackage ../development/octave-modules/econometrics { };
> +
> +    fem-fenics = callPackage ../development/octave-modules/fem-fenics {
> +      # I am still not super sure about this
> +      dolfin = python.pkgs.fenics;
> +      fenics = python.pkgs.fenics;
> +      pkg-config = pkgs.pkg-config;

That's done on the fix-broken-packages branch that I mention [here](https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561332184). 

However, `fenics` isn't a named thing. This was a "placeholder" for now, because I needed to remind myself what was going on here. `fenics` is a library, which is (sort of) in nixpkgs. Right now, `fenics` is only defined and built for the Python package `fenics`, which provides python bindings to the `fenics` **library**. However, I need access to the `fenics` **library**, but since that has no name in nixpkgs (the definition of the `fenics` library for python is in a let-binding), I can't access the library.

The definition of the fenics library can either be moved somewhere else, and be made a distinctly named entity (which I would prefer). Or, I can re-define fenics here again.
