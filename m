From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 17 Jan 2021 20:31:01 +0000
Message-ID: <108562.rc559234323@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558592133@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558592133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r559234323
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

"Moving" the library isn't an octave-specific thing. It's definition would be moved to `pkgs/development/libraries` (or another appropriate place), and then the python module can pull it in as a parameter (and perform any additional configuration there through an override). It's just that right now, there is no way to access the `fenics` package/library directly.

*I* would like it moved, because I imagine more than just these 2 packages rely on the `fenics` library somewhere, so they would benefit from a simpler interface to access the library. But, if there alternatives to accessing the `fenics` library (perhaps by another name), I would love to hear about them, to prevent any additional work from needing to be done.
