From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sun, 14 Jun 2026 22:04:14 +0000
Message-ID: <205690.c4703218444@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4703218444
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided to check what the current progress is for `strictDeps` and `__structuredAttrs`.

Using the following script:

 stats.nix
```nix
rec {
  config = {
    allowAliases = false;
  };

  pkgs = import ./. {
    inherit config;
  };

  inherit (pkgs) lib;

  attrpaths = import ./ci/eval/attrpaths.nix {
    inherit lib;
    extraNixpkgsConfigJson = lib.toJSON config;
  };

  all =
    lib.map
      (path: {
        inherit path;
        package = lib.getAttrFromPath path pkgs;
      })
      (
        lib.subtractLists [
          [
            "haskellPackages"
            "ghcup"
          ]
          [
            "vimPlugins"
            "rust-tools-nvim"
          ]
          [ "release-checks" ]
        ] attrpaths.paths
      );

  partition =
    property:
    lib.zipAttrs (
      lib.map (
        { path, package }:
        let
          result =
            if !(lib.hasAttr property package) then
              "unset"
            else if lib.getAttr property package then
              "true"
            else
              "false";
        in
        {
          ${result} = path;
        }
      ) all
    );

  partitioned = lib.listToAttrs (
    lib.map
      (name: {
        inherit name;
        value = partition name;
      })
      [
        "strictDeps"
        "__structuredAttrs"
      ]
  );

  stats = lib.mapAttrs (_: lib.mapAttrs (_: lib.length)) partitioned;
}
```
I got the attribute list from `./ci/eval/attrpaths.nix` and checked whether corresponding derivations have `__structuredAttrs` / `strictDeps` set. Might be over/under counting some packages depending on what `./ci/eval/attrpaths.nix` actually gives.

Anyways, got the following stats as of 543a37d1a1d8e8aa89de1e7ea40c51e9f1bb8274:
```nix
{
  __structuredAttrs = {
    false = 95550;
    true = 11792;
    unset = 154;
  };
  strictDeps = {
    false = 65849;
    true = 41493;
    unset = 154;
  };
}
```
So we're ~10.9854% of the way there with `__structuredAttrs` and ~38.655% with `scrictDeps`.
