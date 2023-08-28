From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Mon, 28 Aug 2023 10:25:44 +0000
Message-ID: <245623.rc1307242308@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1307242308
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,174 @@
> [...]
> +    Trying to have a filter function that also supports directories will lead to the question of:
> +    What should the behavior be if `./foo` itself is excluded but all of its contents are included?
> +    It leads to having to define when directories are recursed into, but then we're effectively back at how the `builtins.path`-based filters work.
> +
> +  - `./.` represents all files in `./.` _and_ the directory itself, but not its subdirectories, meaning that at least `./.` will be preserved even if it's empty.
> +
> +    In that case, `intersect ./. ./foo` should only include files and no directories themselves, since `./.` includes only `./.` as a directory, and same for `./foo`, so there's no overlap in directories.
> +    But intuitively this operation should result in the same as `./foo`, that not being the case is just confusing.

```suggestion
    But intuitively this operation should result in the same as `./foo` – everything else is just confusing.
```
