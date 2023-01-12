From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Thu, 12 Jan 2023 17:17:24 +0000
Message-ID: <209376.rc1068391653@nixpkgs.nixlore.dev>
In-Reply-To: <209376.rc1065833584@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.rc1065833584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1068391653
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -534,23 +534,53 @@ rec {
> [...]
>      in recurse [] set;
>  
> +  /* Generate an attribute set by mapping a function over a list of
> +     attribute names.
> +
> +     Example:
> +       mapListToAttrs (name: "x_" + name) [ "foo" "bar" ]
> +       => { bar = "x_bar"; foo = "x_foo"; }

> Should `mapAttrsToList` only work on values instead?

`mapAttrsToList` is a ten year old function that works well. Changing it will do more harm than good.

A better framework for understanding the function is that it's `map f ∘ attrsToList`.

> With the preexisting built-in `mapAttrs` function working on only the values, we had to add a `mapAttrs'`.

> I personally believe either `builtins.mapAttrs` should effectively be `lib.mapAttrs'`,

The apostrophe generally refers to the function being either new, or more strict. Both apply in this case. `mapAttrs` can return the attribute set spine (`attrNames` + thunks) without evaluating any of the `attrValues`, whereas `mapAttrs'` is generally more strict, having to evaluate the function for each of the attributes. It does depend on the strictness of the passed function.
Defining a "map" function to operate on single values is quite conventional. It is originally a transformation of a function, although "multi-paradigm" languages may have you believe otherwise; in Nix it is a transformation of a function, and `mapAttrs` is more general, allowing any function to operate on attribute sets instead. `mapAttrs'` requires a curried function.

----------

We are well past the stage where we could have made such breaking changes to `lib`, let alone `builtins`. I think we're over ten years late for that.

A redesign would have to be done as `lib2` and would take a lot more than one change to make it worthwhile. Even then it has a huge cost for the ecosystem; an effort that would be better spent on something more productive.

The only reasonable thing we can do here is one or two functions that are consistent with the current patterns, which gets us back to the inverse of

    map f ∘ attrsToList

which would be

    listToAttrs ∘ map g

or equivalently

    mapAttrs h ∘ listToAttrs

In practice, the list items may not already be in the form of name-value pair attrsets, so the `listToAttrs ∘ map g` variant seems easier to use.
If the list items _are_ in a name-value pair form, then it's likely that another function such as `concatMapAttrs` could have done the job instead, so I'm inclined to dismiss that use case.

-------

For context, consistency in a library like this is very important, because remembering the signatures of individual functions is not feasible. Most of these functions do not pass the [Fairbairn threshold](https://wiki.haskell.org/Fairbairn_threshold) by themselves and are only a net positive because they form a consistent "language" of their own. This "language" only has somewhat of a right to exist for two reasons, which are
 - performance optimizations
 - lack of a truly convenient syntax for composing long chains of functions
