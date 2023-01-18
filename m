From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Wed, 18 Jan 2023 19:42:00 +0000
Message-ID: <188301.rc1073997929@nixpkgs.nixlore.dev>
In-Reply-To: <188301.rc969448408@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.rc969448408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r1073997929
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
> [...]
> +    let
> +      includedPaths =
> +        builtins.filter
> +          filter
> +          (lib.filesystem.listFilesRecursive src);
> +
> +      name =
> +        # Fix the problem of store paths names causing a rebuild every time they change.

I see, so on one hand this shouldn't be a problem anymore with [lazy trees](https://github.com/NixOS/nix/pull/6530), which makes it so that the path to the local flake is not directly a nix store path anymore. But also, that Nix branch would break the use case this intends to fix, because `baseNameOf` for lazy paths (default for flakes) returns something like "virtual0000000000000000000000004-source". While I reported [an issue](https://github.com/NixOS/nix/pull/6530#discussion_r1041441963) with exactly this in that PR, all the proposed solutions would also break the code here (and if you consider paths to always be relative to a filesystem root, it also makes sense). In general I'd say that we shouldn't split "/nix/store/<hash>-<name>" paths and try to infer something from that, it's not very sound in general, not just for the lazy trees PR.

On the other hand, @roberth's proposed solution of just always using `"source"` as the name and deferring changing of that name to other modifier functions sounds much better, I think we should go for that.
