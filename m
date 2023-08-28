From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Mon, 28 Aug 2023 10:31:51 +0000
Message-ID: <245623.rc1307249145@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1307249145
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,174 @@
> [...]
> +- (+) The convenient path coercion like `union ./foo ./bar` wouldn't work for absolute paths, requiring more verbose alternate interfaces:
> +  - `let root = "/nix/store/...-source"; in union "${root}/foo" "${root}/bar"`:
> +    Verbose and dangerous because if `root` was a path, the entire path would get imported into the store.
> +  - `toSource { root = "/nix/store/...-source"; fileset = union "./foo" "./bar"; }`:
> +    Does not allow debug printing intermediate file set contents, since we don't know the paths contents before having a `root`.
> +  - `let fs = lib.fileset.withRoot "/nix/store/...-source"; in fs.union "./foo" "./bar"`:
> +    Makes library functions impure since they depend on the contextual root path, questionable composability.
> +- (+) The point of the file set abstraction is to specify which files should get imported into the store.

```suggestion
  - `let root = "/nix/store/...-source"; in union "${root}/foo" "${root}/bar"`

    Verbose and dangerous because if `root` was a path, the entire path would get imported into the store.

  - `toSource { root = "/nix/store/...-source"; fileset = union "./foo" "./bar"; }`

    Does not allow debug printing intermediate file set contents, since we don't know the paths contents before having a `root`.

  - `let fs = lib.fileset.withRoot "/nix/store/...-source"; in fs.union "./foo" "./bar"`
 
    Makes library functions impure since they depend on the contextual root path, questionable composability.

- (+) The point of the file set abstraction is to specify which files should get imported into the store.

```

That should be a bit nicer to read.
