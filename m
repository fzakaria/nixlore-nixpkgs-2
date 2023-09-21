From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Thu, 21 Sep 2023 16:37:55 +0000
Message-ID: <256417.rc1333343580@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.5bbe67bf67b5@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.5bbe67bf67b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1333343580
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -228,18 +233,114 @@ rec {
> [...]
> +          # TODO: Consider removing that information from the internal representation for performance.
> +          # The file types can still be printed by querying them only during tracing
> +          " (${tree})";
> +
> +      # Only for attribute set trees
> +      traceTreeAttrs = prevLine: indent: tree:
> +        # Make sure to print the previous line first.
> +        # Though foldl' should really be doing that by default, see https://github.com/NixOS/nix/pull/7158

This would be appropriate for `lib.foldl'`, but not for `builtins.foldl'`, which, as a _built-in_, is meant to be a source of stability that expressions can build on for reproducibility.
While adding strictness does not cause impurities of the undetectable kind, it can still cause old expressions to break - for no good reason considering we have a `lib` that can be pinned.

Feel free to change `lib` and add a NixOS release note.
