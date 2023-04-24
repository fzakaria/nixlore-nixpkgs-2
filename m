From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Mon, 24 Apr 2023 17:21:34 +0000
Message-ID: <222981.rc1175584571@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174591237@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174591237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1175584571
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +    _type = "fileset";
> +    inherit tree;
> +    # Computed attributes for caching purposes
> +    # The tree without any null's and empty attribute sets
> +    # Strict
> +    # TODO: Still needed?
> +    # FIXME: This makes equality comparison using `==` much more expensive, which would otherwise work without problems
> +    # No, `==` won't ever work well, because we have the recursive directory cutoff thing, so let's not worry about that, `==` is not supported, maybe we should set `_equalityAlwaysReturnsFalse = x: x` because functions always compare false

Fortunately the `_sparseTree` isn't needed after all, but the `==` problem is still there indeed. I now changed this to a `_noEval = throw "..."`, where the error message gives some alternatives for when equality or printing of file sets is needed
