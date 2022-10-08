From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Sat, 08 Oct 2022 19:17:29 +0000
Message-ID: <193296.c1272381925@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1272381925
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the default values, both have almost never been tested together, and thus never worked. When enabling both, it produces some infinitive recursion error on some packages.

For now, the quickest fix might be to make the two options mutually exclusive; it could disable `checkMeta` if recursive is on, or assert/throw if they're both on?

> My tolerance of undocumented options is limited. If we want to keep it in, it must be properly documented.

I'd be happy to see it documented, regardless of whether it becomes enabled by default or not!

> There is no good way to forbid such recursive trickeries in nixpkgs, therefore checkMeta and checkMetaRecursively are mutually incompatible.

This sounds wrong, I don't see why this can't be fixed. There can't be a true recursive dependency here between the two derivations. A simple fix to this seems like it would just be to ignore `attrs.meta.available`, so it can't be set via `mkDerivation { meta.available = x; }` (it already can't be; if that's **really** what you wanted, you need to use `addPassthru` or something) - it doesn't even really need to be type-checked if it's only set by `mkDerivation`.

> There are packages like libsysprof-capture which have the following line `meta = sysprof.meta // {`.

You could even consider this to be poor form, and encourage the following instead:

```nix
mkDerivation {
  meta = {
    inherit (sysprof.meta) license platforms etc;
  };
```

> However, it is possible to build a custom check that does the same recursive decent externally:

While it can be done, it feels like a bit of a hack? Efficiency also seems a bit complicated compared to the free thunks you get from having `meta.available`

also the concerns stated in #194058 seem relevant to mention here.
