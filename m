From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 13 Jan 2021 15:57:57 +0000
Message-ID: <108562.rc556636409@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r556636409
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      overridenPython = let
> +        packageOverrides = self: super: {
> +          sympy = super.sympy.overridePythonAttrs (old: rec {
> +            version = python2Packages.sympy.version;
> +            src = python2Packages.sympy.src;
> +          });
> +        };
> +      in python.override {inherit packageOverrides; self = overridenPython; };

as far as I can tell this is still `python2`
