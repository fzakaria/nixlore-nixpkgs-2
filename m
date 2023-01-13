From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 10:34:51 +0000
Message-ID: <209375.rc1069220818@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069220818
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +  # (generally `/`) and a subpath
> +  deconstructPath =
> +    let
> +      go = components: path:
> +        # If the parent of a path is the path itself, then it's a filesystem root
> +        if path == dirOf path then { root = path; inherit components; }
> +        else go ([ (baseNameOf path) ] ++ components) (dirOf path);
> +    in go [];

```suggestion
      split = segments: path:
        # If the parent of a path is the path itself, then it's a filesystem root
        if path == dirOf path then { root = path; inherit segments; }
        else split ([ (baseNameOf path) ] ++ segments) (dirOf path);
    in split [];
```

The widely used term is "path segment". Example: https://man7.org/linux/man-pages/man7/uri.7.html

`go` is so generic that it doesn't say anything. I've often seen `inner` or `recurse` for these helper functions. But since we know what it does, we may as well express this.
