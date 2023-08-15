From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Tue, 15 Aug 2023 00:18:38 +0000
Message-ID: <245623.rc1294078452@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1292554273@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1292554273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1294078452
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

Note to self: Reuse the benchmark and Nix code from https://github.com/NixOS/nix/issues/8820#issuecomment-1678256565, maybe even export the Nix code as a new function under `lib.sources`, since it's useful on its own and could use a bunch of testing, the implementation is very non-trivial. It would also remove the nastiest code from the file set combinators implementation.
