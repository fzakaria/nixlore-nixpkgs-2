From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 10:53:33 +0000
Message-ID: <255025.rc1325771419@nixpkgs.nixlore.dev>
In-Reply-To: <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325771419
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -266,9 +325,92 @@ rec {
> [...]
> +      first = head filesets;
> +
> +      # To be able to union filesetTree's together, they need to have the same base path.
> +      # Base paths can be unioned by taking their common prefix,
> +      # e.g. such that `union /foo/bar /foo/baz` has the base path `/foo`
> +
> +      # A list of path components common to all base paths
> +      commonBaseComponents = foldl'

The `foldl'` will only evaluate to WHNF for each item, which means that it can still build thunks (in e.g. an attr) that require a proportional amount of stack space when they are forced _later_.

Could you add a test with a massive number of subdirectories? I don't know which kind of structure is most risky. Deep directories for sure, but those are probably not relevant. Maybe something like `./src/dir<n>/file`.

The evaluator is responsive to `ulimit -s`, so you could perhaps use that to encounter problems sooner, and figure out numbers that make sense to avoid false positives and false negatives with enough margin for Nix to change its stack consumption proportions.
