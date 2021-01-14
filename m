From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 14 Jan 2021 08:42:41 +0000
Message-ID: <108562.rc557212041@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc554533576@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc554533576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557212041
X-GitHub-Login: ravenjoad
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

Right now, I have managed to find a way to not need the override at all. Instead of re-writing the python interpreter (that has an environment where sympy and mpmath are present), that particular python has been added to the `PATH`, so that octave can perform a normal look-up of `python3` in the environment variables.

In theory, this should work for any other package that also uses `PATH` to find the location of its other run-time dependencies.
