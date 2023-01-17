From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Tue, 17 Jan 2023 19:35:03 +0000
Message-ID: <209375.rc1072709212@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069220818@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069220818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1072709212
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

Components seems more widely used: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1072691860
