From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 15:55:00 +0000
Message-ID: <244358.rc1268284524@nixpkgs.nixlore.dev>
In-Reply-To: <244358.rc1268266262@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.rc1268266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268284524
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,6 +271,46 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
>          joinRelPath components;
>  
> +  /*
> +  Split the filesystem root from a path.
> +  The result is an attribute set with these attributes:
> +
> +  - `root`: The filesystem root of the path, meaning that this directory has no parent directory.
> +  - `subpath`: The normalised subpath string that leads to the given path from the filesystem root, see `lib.path.subpath.normalise`

`subpath.{isValid,normalise}` is pretty much a definition I'd say, and `normalise` (which is referred to here) refers to `isValid` itself. Though while `isValid` describes the syntax, it doesn't define the semantics/meaning of subpaths, which is being implied here.

How about just rewording this to not imply any semantics of subpaths, it's really not necessary:

```suggestion
  - `subpath`: The normalised subpath string (see `lib.path.subpath.normalise) that when appended (see `lib.path.append`) to `root` returns the original path.
```

Edit: Applied this now
