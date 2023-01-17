From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 17 Jan 2023 21:34:54 +0000
Message-ID: <210423.rc1072853939@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069319503@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069319503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1072853939
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +        if path == dirOf path then { root = path; inherit components; }
> +        else go ([ (baseNameOf path) ] ++ components) (dirOf path);
> +    in go [];
> +
>  in /* No rec! Add dependencies on this file at the top. */ {
>  
> +  /*
> +  Whether the second path is a descendant of the first path, or equal to it.

I'm not saying a path _is_ a tree, I'm saying it represents one. E.g. if you import /foo into the store is will also import /foo/bar because it's a descendant.

But I now see that this doesn't really hold when the paths don't exist, a parent-descendant relationship doesn't make sense then. So yes agreed this naming isn't ideal.
