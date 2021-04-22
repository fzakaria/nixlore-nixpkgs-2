From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 16:48:54 +0000
Message-ID: <120220.rc618577043@nixpkgs.nixlore.dev>
In-Reply-To: <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r618577043
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,49 @@ else
> [...]
> +      The Python derivation '${name}' depends on a Python derivation
> +      named '${drvName drv}', but the two derivations use different versions
> +      of Python:
> +
> +          ${leftPadName name (drvName drv)} uses ${python}
> +          ${leftPadName (drvName drv) name} uses ${toString drv.pythonModule}
> +
> +      Possible solutions:

Maybe there should be additional explanation that would make it easier to determine which route should be attempted first.

e.g. `If ${drvName drv} provides an executable used during the build, move ${drvName drv}...`,
`If ${drvName drv} provides a library used during build, change ${name}'s...`.

I'd also make all drv names (including `${name}`) use single quotes; would require some slight rewording to remove the possessive `${name}'s`.
