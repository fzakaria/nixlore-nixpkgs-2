From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.intersection`: init
Date: Wed, 11 Oct 2023 10:49:37 +0000
Message-ID: <257356.rc1354696877@nixpkgs.nixlore.dev>
In-Reply-To: <257356.patch.4ecf0258149f@nixpkgs.nixlore.dev>
References: <257356@nixpkgs.nixlore.dev> <257356.patch.4ecf0258149f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257356#discussion_r1354696877
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -276,6 +278,45 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +    with the first argument being evaluated first if needed.
> +
> +    Type:
> +      intersection :: FileSet -> FileSet -> FileSet
> +
> +    Example:
> +      # Limit the selected files to the ones in ./., so only ./src and ./Makefile
> +      intersection ./. (unions [ ../LICENSE ./src ./Makefile ])

For a more realistic example that readily applies in many projects:

```nix
let buildFiles = fileFilter (f: f.ext != "nix") ../.;
in intersection buildFiles (unions [ ../build-support ./src ./Makefile ])
```

Not sure if I got the filter right. Had to change `LICENSE` in order to realistically encounter `.nix` files in the union.
