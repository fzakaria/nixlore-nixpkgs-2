From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sat, 12 Aug 2023 14:06:20 +0000
Message-ID: <246939.rc1292320033@nixpkgs.nixlore.dev>
In-Reply-To: <246939.patch.d82aa84066b4@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev> <246939.patch.d82aa84066b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#discussion_r1292320033
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -35,6 +35,18 @@ merging is handled.
> [...]
>  
> +`types.enumAttrs` *`attrs`*
> +
> +:   A type that takes one attribute name of the attrset *`attrs`* and maps it
> +    to it's value, e.g. `types.enumAttrs { "name" = "value"; ... }`.
> +    Multiple definitions cannot be merged.
> +
> +`types.enumWith` *`mapping`*

We have somewhat of a pattern where a function named `*With` takes an attribute set for its arguments, to supplement an earlier version of the function that could not be extended because of positional arguments.

I don't think we have a familiar concept of "mapping" in Nix land. "Association list" would be a more accurate term, which I think is worth to be propagated (from Haskell?). Coming to think of it, "name-value list" is even better because we have names for the pair, however, it doesn't have to be a name, right? Isn't the point of this function that it doesn't have to be a string? I think it should be "key-value list" then. Key doesn't have the same hint of stringiness.
