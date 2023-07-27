From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 27 Jul 2023 15:35:18 +0000
Message-ID: <222981.rc1276468897@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1276468897
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +    if isAttrs tree then
> +      traceTreeAttrs intermediate "" tree
> +    else
> +      intermediate;
> +
> +  # Coerce and normalise the bases of multiple file set values passed to user-facing functions
> +  # Type: String -> [ { context :: String, value :: Any } ] -> { commonBase :: Path, trees :: [ <tree> ] }
> +  _normaliseBase = function: list:

For my own future reference for once I get to implementing the combinators (in particular `intersect`):

This function here should only be used for `union`, not for `difference` or `intersect`. In particular:
- For `union`, the resulting base path should be the common prefix of all the inputs base path, e.g. `union /foo /foo/bar` should give `/foo` as the base, this is what this function does
- For `intersect`, the resulting base path should be the path with the most components of the input bases, e.g. `intersect /foo /foo/bar` should give `/foo/bar` as the base. If the paths don't overlap, an empty set is returned.
  - TODO: What base should an empty result have? E.g. `intersect /foo /bar`, should that give an error, pick `/foo` or `/bar` arbitrarily, or use `/`? Maybe the notion of a special empty file set value should be introduced.
- For `difference`, the resulting base is the same as the base from the first argument, e.g. `difference /foo /` has base `/foo`.
