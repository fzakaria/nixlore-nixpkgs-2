From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 11:04:56 +0000
Message-ID: <209375.rc1069256322@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069256322
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +          (paths != {})
> +          "lib.path.difference: An empty attribute set was given, but was expecting a non-empty attribute set";
> +        head deconstructed;
> +
> +      # The common root to all paths, errors if there are different roots
> +      commonRoot =
> +        # Fast happy path in case all roots are the same
> +        if all (dec: dec.root == first.root) deconstructed then first.root

```suggestion
        if all (path: path.root == first.root) deconstructed then first.root
```

I think whenever you hold a path, you should call it `path`, even if it's deconstructed.
