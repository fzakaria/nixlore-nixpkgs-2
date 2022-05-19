From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: allow custom `submoduleWith` descriptions
Date: Thu, 19 May 2022 13:44:19 +0000
Message-ID: <173621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173621
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the only way to set the description for a submodule type is to use `freeformType`. This is not ideal as it requires setting a freeform type, and evaluates the submodule config unnecessarily. Instead, add a `description` argument to `submoduleWith`.

The motivation for this is to be able to evaluate [Home Manager's NixOS module options](https://github.com/nix-community/home-manager/blob/cb9f03d519cf96fcd7dfb990cc0e586a62ca6e69/nixos/default.nix#L51-L113) in nixos-search with minimal evaluation. To get the description for the `attrsOf hmModule` type, we currently need to evaluate the whole HM module stack in order to know whether there's a `freeformType` to get the description from, which requires access to the `pkgs` argument.

I also added a trivial `lib.maybe` function to simplify the `if x != null then x else y` pattern. The name is inspired by Haskell (well, `fromMaybe` is more accurate) but I'm open to better suggestions.

--------

We really need to simplify the `payload`/`binOp` logic at some point... something like
```nix
{
  op = {
    modules = concatLists;
    specialArgs = mergeDisjointAttrs;
    description = mergeEqualValues;
    # ...
  };
}
```
would be nice, short of a meta-type system.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173621
base-commit: 00e9d7ab7a184d23027ee994771904d69dcc7c07
