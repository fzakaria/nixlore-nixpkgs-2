From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Sat, 12 Aug 2023 23:51:58 +0000
Message-ID: <245623.rc1292554273@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1292554273
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,165 @@
> [...]
> +
> +    In that case, `intersect ./. ./foo` should only include files and no directories themselves, since `./.` includes only `./.` as a directory, and same for `./foo`, so there's no overlap in directories.
> +    But intuitively this operation should result in the same as `./foo`, that not being the case is just confusing.
> +- (+) This matches Git also only supporting files, so developers are already used to it
> +- (-) Empty directories (even if they contain nested directories) are neither representable nor preserved when coercing from paths.
> +  - (+) It is very rare that empty directories are necessary.
> +  - (+) We can implement a workaround, allowing `toSource` to take an extra argument for ensuring certain extra directories exist in the result.
> +- (-) It slows down store imports, since the evaluator needs to traverse the entire tree to remove any empty directories

Having done some brief benchmarks, it turns out this might actually be very significant. While it does make the design nice to strictly never have empty directories, in practice almost nobody uses or cares about empty directories. So we'd be paying a significant performance cost for an insignificant benefit. It could be optimized in Nix itself, but even that takes considerable effort with the same insignificant benefit.

The one decent alternative I can think of is to not remove empty directories within directories that don't have to be recursed into. So e.g. `./.` as a fileset would not remove any empty directories. but `fileFilter pred ./.` would, because `fileFilter` has to recurse into the entire thing.

I will add a proper benchmark for this so we can reason about this easier.
