From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Mon, 24 Apr 2023 18:01:49 +0000
Message-ID: <222981.rc1175622332@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174593352@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174593352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1175622332
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +                    if pred set
> +                    then type
> +                    else null
> +              ) (directoryEntries path tree);
> +          in create (filterTree base "directory");
> +
> +        /*
> +        Limit a file set to only the files for which any path component satisfies some predicate.

The use case for this is filtering out directories that occur at various levels in the directory hierarchy and it's either too bothersome to list all of them individually, or they get created by tooling during development (where you might run the tooling in various locations, like how `nix-build` creates `./result`, though then it would be a file, not a directory).

I can imagine things like
- `node_modules`
- `dist-newstyle`
- `target`
- `__pycache__`
- This shouldn't be common, but if your root can access multiple Git repositories, `.git` (the same for other version control software)

Also another reason is just compatibility with `builtins.path`-like filters, because those usually work that way for `type == "directory"`)

> Also since this is about components, I have a feel for what the last component means, but what determines the first?

In the most recent rewrite of this I fixed it so that the components are now only relative to the root path, so in other words:

When `/foo` is the root, for `/foo/bar/baz/qux.nix` to be included in `directoryMatching pred`, `pred "bar"` or `pred "baz"` must be true.
