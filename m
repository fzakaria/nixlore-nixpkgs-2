From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 27 Jul 2023 15:37:55 +0000
Message-ID: <222981.rc1276472060@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1276468897@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1276468897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1276472060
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

This not being done leads to this error when it should work just fine:
```
nix-repl> fileset.toSource { root = ./lib; fileset = fileset.intersect ./lib ./.; }
error: lib.fileset.toSource: Expected attribute `fileset` to not be influenceable by any paths outside `root`, but `lib.fileset.getInfluenceBase fileset` "/home/tweagysil/antithesis/nixpkgs" is outside `root`.
```
