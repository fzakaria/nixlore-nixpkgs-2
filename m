From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Fri, 11 Aug 2023 19:29:27 +0000
Message-ID: <245623.rc1291709450@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283550012@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283550012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1291709450
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,85 @@
> [...]
> +- `./a/x` turns into a file set containing only `a/x`
> +- `./a/b` turns into a file set containing only `a/b/y`
> +- `./c` turns into an empty file set, since neither `c` nor `c/d` contain any files
> +
> +## Influence tracking {#sec-fileset-influence-tracking}
> +
> +File sets internally track the top-most directory that could have an influence on the included files.
> +This is used by [`toSource`](#function-library-lib.fileset.toSource) to ensure that only files under the `root` can be included.

I now removed the mention of it from the manual and added an [internal design document section](https://github.com/tweag/nixpkgs/blob/fileset.toSource/lib/fileset/README.md#influence-tracking) for it
