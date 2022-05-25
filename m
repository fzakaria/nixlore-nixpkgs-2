From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Wed, 25 May 2022 17:15:45 +0000
Message-ID: <163617.rc881917533@nixpkgs.nixlore.dev>
In-Reply-To: <163617.rc877064559@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev> <163617.rc877064559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#discussion_r881917533
X-GitHub-Login: roberth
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

This reminds me of [`Html` in Elm](https://discourse.elm-lang.org/t/why-is-html-a-single-dom-node/3966/2), which is also an inherently monoidal type that they're constantly putting in lists (the free monoid) for no good reason. Similar to their `[Html] -> Html` operation (`` or ``), our concat operation (`x: { imports = x; }`) is also leaky. It leaks through in error messages with `anon-`-something-something strings.

I've embraced the leakiness and I've work with the rules:
 1. keep the conversions to a minimum (they're leaky)
 2. keep the interface simple
     - we don't have a use case for defining lists of modules, and it's still covered by `mkMerge`
     - `submodule` doesn't support lists, so why should `deferredModule`?

It'd be a different store if lists of modules were _always_ considered to be valid modules. This would include the `submodule` argument, `submodule` definitions, `imports` _items_, `evalModules { modules }` items, etc.

> my general dislike of lists

I share the dislike, as they imply ordering, which is often not necessary or desirable in a declarative system. In this case though, they are only as unnecessary and undesirable as in the rest of the modules system - not something we can expect to solve here.

> `disabledModules`

The best solution to removals is not to include the things in the first place.
`disabledModules` should operate just fine on the parent module and on path-imported ones. Anonymous ones will be equally problematic as anonymous submodules.

> though finding out how to actually refer to modules in the list is pretty hard.

Do you mean list indexing? That's not something I'd think of, but I guess someone could try - and eventually fail horribly.

I guess this might be reason to make it slightly harder? Although `x.imports !! y` isn't much of an obstacle over `x !! y`., especially compared to writing the function that only removes one element. I don't think we have that in `lib`?

I suppose I'm not entirely opposed to returning a single module. Given my argumentation, do you still think I should do it? (or something else)
