From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 10 Jan 2021 08:51:44 +0000
Message-ID: <108562.rc554533576@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554533576
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ KarlJoad ];
> +    description = "Adds symbolic calculation features to GNU Octave";
> +  };
> +}).overrideAttrs (oldAttrs: rec {
> +  dontUnpack = false;
> +  buildPhase = ''
> +      substituteInPlace inst/private/defaultpython.m --replace python3 ${pythonEnv}/bin/python

A ~year ago, I had a working octave with sympy, where the only two things I did were:

1. Wrapping octave with `--prefix PATH ${pythonEnv}/bin` and pythonEnv was similar to yours.
2. Adding the package with `pkg add_prefix` and `pkg load symbolic`.

That worked (until symbolic broke due to the new sympy). Maybe we should handle packages like symbolic differently? Perhaps by introducing a hook?
