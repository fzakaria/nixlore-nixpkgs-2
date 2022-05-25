From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Wed, 25 May 2022 16:18:31 +0000
Message-ID: <163617.rc881854291@nixpkgs.nixlore.dev>
In-Reply-To: <163617.rc877064559@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev> <163617.rc877064559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#discussion_r881854291
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -537,6 +537,14 @@ rec {
>        modules = toList modules;
>      };
>  
> +    # A module to be imported in some other part of the configuration.
> +    deferredModule = mkOptionType {
> +      name = "deferredModule";
> +      description = "module";
> +      check = t: isAttrs t || isFunction t;

Hmm, it bothers me a bit that the result of this type is a list, but the input is a single element. This is in contrast to essentially all other types whose input and output types are generally the same.

Also, if the input type is also a list (which I think also makes more sense, since it's how `imports`, the `modules` argument for `evalModules`/`submoduleWith` works), then it might make sense to use the `listOf` type to implement it.

Which then brings me to my general dislike of lists, the main problem being that it's not possible to remove entries once added. I guess in this case it's somewhat fine though, because I believe `disabledModules` can be used to essentially remove modules from the list, though finding out how to actually refer to modules in the list is pretty hard.
