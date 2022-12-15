From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 11:25:26 +0000
Message-ID: <205190.rc1049524019@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1218950063@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1218950063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049524019
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/normalise.nix b/lib/path/tests/normalise.nix
> @@ -0,0 +1,34 @@
> [...]
> +#
> +# stringsDir is a flat directory containing files with randomly-generated
> +# path-like values
> +#
> +# This file should return a { <value> = <lib.path.subpath.normalise value>; }
> +# attribute set for each value. If `normalise` fails to evaluate,
> +# "" is returned instead. If not, the result is normalised again and returned
> +# too

This comment really confused me. This suggestion is based on the proposal to just pass the list of strings directly.
```suggestion
# Given a list of path-like strings, return a list of attribute sets of the following form:
#
#     { <string> = <lib.path.subpath.normalise string>; }
#
# If `normalise` fails to evaluate, the attribute value is set to `""`.
# If not, the resulting value is normalised again and an appropriate attribute set added to the output list.
```
