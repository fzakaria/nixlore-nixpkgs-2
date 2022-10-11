From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Tue, 11 Oct 2022 17:16:01 +0000
Message-ID: <112083.rc992593513@nixpkgs.nixlore.dev>
In-Reply-To: <112083.patch.11ff33e7dd9d@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev> <112083.patch.11ff33e7dd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#discussion_r992593513
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +72,108 @@
> [...]
> +  */
> +  memoizePathFunction =
> +    # Function to memoize
> +    f:
> +    # What to return when a path does not exist, as a function of the path
> +    missing:
> +    # Filesystem location below which the returned function is defined. `/.` may be acceptable, but a path closer to the data of interest is better.
> +    root:

Since this is a rather special function, 3 arguments and no clear order to them, I'd say this benefits from making it an attribute set argument
```suggestion
    {
    # Function to memoize
    f,
    # What to return when a path does not exist, as a function of the path
    missing,
    # Filesystem location below which the returned function is defined. `/.` may be acceptable, but a path closer to the data of interest is better.
    root,
    }
```
