From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Fri, 13 Oct 2023 10:18:18 +0000
Message-ID: <254790.rc1358073458@nixpkgs.nixlore.dev>
In-Reply-To: <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r1358073458
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -710,6 +710,23 @@ rec {
> [...]
> +      }: mkOptionType rec {
> +      name = "taggedSubmodules";
> +      description = "one of ${concatStringsSep "," (attrNames types)}";
> +      check = x: if x ? type then types.${x.type}.check x else throw "No type option set in:\n${lib.generators.toPretty {} x}";
> +      merge = loc: foldl'
> +        (res: def: types.${def.value.type}.merge loc [
> +          (lib.recursiveUpdate { value._module.args = specialArgs; } def)
> +        ])

This makes it impossible btw to use `mkMerge` if one of the items to be merged is missing a `type`. Minimal example in `disko` where I encountered this ~yesterday:

``` nix
{ lib, ... }:

with lib;

let
  mkDataset = cfg: mkMerge [ cfg { type = "zfs_fs"; } ];
  mkLegacyMount = p: { mountpoint = p; options.mountpoint = "none"; };
in {
  disko.devices.zpool.tank.datasets = mapAttrs (const mkDataset) {
    "foo" = mkLegacyMount "/foo";
    "bar" =mkLegacyMount "/bar";
  };
}
```

This gives the following error:

```
       error: No type option set in:
       {
         mountpoint = "/bar";
         options = {
           mountpoint = "none";
         };
       }
```

AFAIU this happens because each declaration on its own is passed into the wrapped type, i.e. the stuff from `mkLegacyMount` is passed unmerged, i.e. without the `type` from `mkDataset`.

Anyways, having attr-sets inside the module system where the surroundings (i.e. `mkIf`/`mkMerge`/etc) "silently" stop working[1] isn't very nice and it would be cool if this could get fixed. Alternatively I'd also be fine with a better error message that catches this issue properly (it's already rather simple to break a module evaluation in a way that it's hard to figure out the culprit and I'd rather not have yet another case).

[1] well, it fails, but it doesn't tell you that it fails because of `mkMerge`.
