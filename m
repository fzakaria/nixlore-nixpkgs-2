From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Tue, 17 Jan 2023 19:40:41 +0000
Message-ID: <209375.rc1072713721@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069220818@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069220818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1072713721
X-GitHub-Login: infinisil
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

I think `go` as a convention is fine. It's a name that doesn't usually conflict with anything else and to the people familiar with it it's clear what the function is (a very local recursive function). It also doesn't make sense to invent a new name for it since it's just a helper function that does the same thing as the parent function. I don't think anything would be gained by naming this differently.

Particularly in this case if we wanted to call the main function `splitPath` and this local function `split`, then we already have a slight potential confusion between the two. Additionally however we also have `builtins.split` already imported into this scope, and while the `split` here would shadow it, it can still be confusing.

So I think `go` is just fine here
