From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 18 Jan 2023 16:10:09 +0000
Message-ID: <210423.rc1073745762@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069319503@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069319503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1073745762
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +        if path == dirOf path then { root = path; inherit components; }
> +        else go ([ (baseNameOf path) ] ++ components) (dirOf path);
> +    in go [];
> +
>  in /* No rec! Add dependencies on this file at the top. */ {
>  
> +  /*
> +  Whether the second path is a descendant of the first path, or equal to it.

We could use `startsWith /foo /foo/bar` instead, which mirrors Rust's [`starts_with`](https://doc.rust-lang.org/std/path/struct.Path.html#method.starts_with).

Only then it's a bit unclear what the `isProperDescendantOf` version should be. Maybe we can just leave that function out, users can always have an additional `!=` check when they need that version.

Another problem then would be what [`lib.path.difference`](https://github.com/NixOS/nixpkgs/pull/209375) should return, `commonStart` sounds odd, maybe we could just use `prefix` then at the cost of some consistency.

---

I guess calling this `hasPrefix` might indeed be the best option locally, but I really don't like the potential confusion with `lib.strings.hasPrefix`, which notably has totally unexpected behavior for paths:

```
nix-repl> lib.strings.hasPrefix ./lib ./lib/cli.nix
false
```

And it's exported from `lib`:
```
nix-repl> lib.hasPrefix ./lib ./lib/cli.nix
false
```

We could perhaps change `hasPrefix` to give an error for path values, but that's a breaking change. Though I think that might be the best way forward because honestly most `lib.strings` functions don't make a lot of sense to call on paths directly, they all implicitly convert them to store paths.
