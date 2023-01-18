From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Wed, 18 Jan 2023 14:45:53 +0000
Message-ID: <209375.rc1073631319@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069220818@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069220818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1073631319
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

Alright, `split` doesn't fit because it shadows an existing symbol. Still, `go` isn't helpful for reading the code, and code should be easy to read no matter how internal it is. The name should at least hint at why the function is there. So why not `recurse`?
