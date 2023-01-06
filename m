From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Fri, 06 Jan 2023 19:13:28 +0000
Message-ID: <208227.rc1063711610@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1059158371@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1059158371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1063711610
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -829,6 +829,17 @@ rec {
> [...]
>            else mergeOneOption loc defs;
> +      getSubOptions = prefix: t2.getSubOptions prefix // t1.getSubOptions prefix;
> +      getSubModules =
> +        if t1.getSubModules == null && t2.getSubModules == null then null
> +        else if t1.getSubModules == null then t2.getSubModules
> +        # FIXME If both t1 and t2 have submodules, we should return the concatenation of both lists;
> +        # however this causes "option is already defined" errors seemingly due to `fixupOptionType`
> +        # for types of the form `either someSubmodule (listOf someSubmodule)`.

After taking the time to read and understand the code, it's clear what the problem is: together, `getSubModules` and `substSubModules` (introduced in https://github.com/NixOS/nixpkgs/pull/3856) basically define an optional `Lens Type [Module]` whose sole purpose is to apply `setDefaultModuleLocation opt._file` [over](https://hackage.haskell.org/package/lens-5.2/docs/Control-Lens-Combinators.html#v:over) the submodules declared in a given file. A lens has only one target, which has worked fine until now because all type constructors had at most one subtype except `either` which just pretended it didn't have submodules.

What we really want is a `Traversal` so that we can map over both targets of `either` independently. But we never actually need to extract the submodules out of a type, we only need to be able to map a function over them, i.e. we want `mapSubModules :: ([Module] → [Module]) → Type → Type` (or `Module → Module`, shouldn't really matter).

Implementing this function is tricky, because of things like `listOf foo // { description = "bar"; }`. If we just defined `(listOf foo).mapSubModules = f: listOf (foo.mapSubModules f)`, we wouldn't have `t.mapSubModules id == t` in general because the above type would lose its overridden description. So we need some sort of short-circuiting mechanism where `mapSubModules` returns `null` to signal that there are no submodules, and the caller interprets that as "return the type unchanged". (Same as what currently happens when `t.getSubModules == null`.) This means that types-containing-submodules can't be overridden (e.g. `addCheck` won't work), but this is currently the case so it should be fine.

I've implemented this as a messy proof of concept; it seems to work fine. The only change in the NixOS manual is that the option [services.postgrey.socket](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/postgrey.nix#L10) now displays the suboptions `addr` and `port` from the right submodule in addition to `path` and `mode` from the left one. This is a bit confusing, maybe we should have `services.postgrey.socket.<left>.path` and `services.postgrey.socket.<right>.addr`?

Instead of implementing `mapSubModules` mechanically for every type, maybe there's hope to use the generic `functor` stuff. Only `submoduleWith` and `deferredModuleWith` would need a custom implementation.

----------------

This is actually entirely orthogonal to the discussion about whether the manual should include "duplicates" like `DNSPort.foo` and `DNSPort.*.foo`. If we want that, all we need to do is change `either`'s `getSubOptions` to `p: { _t1 = t1.getSubOptions p; _t2 = t2.getSubOptions p; }` (see the comment [here](https://github.com/NixOS/nixpkgs/blob/f6e032322c387a5df519a9758cc1c848f871ff3f/lib/types.nix#L748-L754) for why that works).
