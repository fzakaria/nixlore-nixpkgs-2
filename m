From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 20:27:17 +0000
Message-ID: <145296.rc746960583@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r746960583
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +    Example:
> +    listOrphans { node = pkgs; }
> +    => [ "bar" ]
> +    listOrphans { node = pkgs; minMaintainers = 2; }
> +    => [ "foo" "bar" ]
> +    listOrphans { node = pkgs; minMaintainers = 2; recur = [ "pkgs" ]; }
> +    => [ "pkgs.foo" "pkgs.bar" ]

```suggestion
    It works recursively, so theoretically you can find unmaintained packages in the whole nixpkgs.
    However, evaluation errors halt the execution, and these type of errors can't be caught by builtins.tryEval.
    So use it in a smaller subset of packages that you're interested.

    Example:
      listOrphans { node = pkgs; }
      => [ "bar" ]
      listOrphans { node = pkgs; minMaintainers = 2; }
      => [ "foo" "bar" ]
      listOrphans { node = pkgs; minMaintainers = 2; recur = [ "pkgs" ]; }
      => [ "pkgs.foo" "pkgs.bar" ]
```
