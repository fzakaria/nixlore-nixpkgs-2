From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Tue, 05 Mar 2024 19:03:48 +0000
Message-ID: <158781.rc1513355275@nixpkgs.nixlore.dev>
In-Reply-To: <158781.rc809353383@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev> <158781.rc809353383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#discussion_r1513355275
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -110,4 +110,94 @@ rec {
> [...]
> +    Creates an overridable attrset with encapsulation.
> +
> +    This is like `makeExtensible`, but only the `public` attribute of the fixed
> +    point is returned.
> +
> +    Synopsis:
> +
> +        r = encapsulate (final@{extend, ...}: {

I suppose a more realistic alternative is
```nix
lib.encapsulate ({ this, extend, ... }: {
  # ...
  public.withSomething = s: extend ({ this, extend, super, ... }: { something = s; }); });
}
```
We don't have renaming for such parameters though, which can make nested use awkward, as seen with not-just-data submodules, which have the same problem.

rant and analogy with module system
Also before you know it, someone will want to extend that attrset, and we'll have `encapsulateWith { specialArgs = ...; }`, even though `super` can fill the role of `specialArgs`. They're actually oddly similar.
Overlays have `//` for "lateral" composition (idk, is that term taken?), whereas the module system has option merging for that. `extendModules` then lines up with `extends`. `extendModules` relies on the lexical scope (ie `config`) to provide the "super" context, whereas in overlays it's an explicit parameter. `specialArgs` is effectively an extension of all modules' lexical scope, so it's a close analog of `super`.
This seems like an overreaction though.

The lack of nested "formals" (`{ this@{ foo, ... }, ... }: <body>`) could be a feature though, because then it's not possible to do the equivalent of what's currently `lib.encapsulate ({ foo, ... }: <body>)`, which doesn't work, because such lambdas are strict (a phenomenon very relevant to [`lazyFunction`](https://github.com/NixOS/nixpkgs/pull/194514), for some context).
