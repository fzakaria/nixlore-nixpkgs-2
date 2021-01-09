From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow submodules to use custom `lib`/`evalModules`
Date: Sat, 09 Jan 2021 06:49:49 +0000
Message-ID: <98952.c757106852@nixpkgs.nixlore.dev>
In-Reply-To: <98952@nixpkgs.nixlore.dev>
References: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952#issuecomment-757106852
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to implement the idea from https://github.com/NixOS/nixpkgs/pull/98952#issuecomment-699718509, which would result in a safe use of this kind of feature. However the fix for 1.b is very restricting.

As an alternative, I think this should rather be fixed by ensuring that all functions which interact with the module evaluation (like `mkOption`, `mkDefault`, but also all `types`) are just implemented by propagating their arguments. This is already the case for `mkDefault`, which just turns into `{ _type = "override"; priority = 1000; content = ...; }`. This is also almost the case with `mkOption`. The bigger problem are the `types`. There would have to be changed to e.g.

```nix
{
  attrsOf = elemType: {
    _type = "option-type";
    name = "attrsOf";
    argument = elemType;
  };
}
```

While the module evaluation side would then actually take care of implementing this type. We could also have a `_type = "option-type-api"`, which would expose a stable interface for custom third-party type definitions.

With these changes we'll be able to write modules like
```nix
{ lib, ... }: {
  # A nested submodule that uses a different `lib` for its evaluation
  options.some.submodule = lib.mkOption {
    # Even though we use the toplevel modules `lib` value, the module evaluation can decide how `attrsOf` is implemented for itself.
    type = lib.types.attrsOf lib.types.int;
  };

  # Meanwhile options in the toplevel module evaluation work as well with the same `lib`
  options.normal = lib.mkOption {
    type = lib.types.attrsOf lib.types.int;
  };
}
```

This is a rather big undertaking, but I think it's a step in the right direction, and not just for the motivation I gave in this PR. This goes toward having a stable module system API, which we currently don't really have. Especially the `types` are rather interlinked with the module system which would be nice to change.
