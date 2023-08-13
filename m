From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Sun, 13 Aug 2023 02:21:17 +0000
Message-ID: <245623.rc1292614228@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1292554273@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1292554273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1292614228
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

Thinking about this some more, I don't think that alternative is okay. It leads to unexpected and hard-to-explain semantics which we could not get away from. The right solution is to have better support for this in Nix itself, e.g. by adjusting `builtins.path` as I just suggested here: https://github.com/NixOS/nix/issues/8820
