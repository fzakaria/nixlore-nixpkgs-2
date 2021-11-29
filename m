From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Mon, 29 Nov 2021 18:55:00 +0000
Message-ID: <145296.r818188792@nixpkgs.nixlore.dev>
In-Reply-To: <145296@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#pullrequestreview-818188792
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The implementation of the `listOrphans` function was rather non-optimal, so here's a better version:
```nix
{
  /* Returns a list of addresses from the node attrset/package of orphan packages.

     It works recursively, so theorically you can find unmaintained packages in the whole nixpkgs.
     However, evaluation errors halt the execution, and these type of errors can't be caught by builtins.tryEval.
     So prefer to use it in smaller package sets you might be interested.

     Example:
       listOrphans { node = pkgs; }
       => [ "bar" ]
       listOrphans { node = pkgs; minMaintainers = 2; }
       => [ "foo" "bar" ]
       listOrphans { node = pkgs; minMaintainers = 2; recur = [ "pkgs" ]; }
       => [ [ "pkgs" "foo" ] [ "pkgs" "bar" ] ]
  */
  listOrphans =
    {
    # The packages
    packages,
    # Maximum recursion depth.
    maxDepth ? 20,
    # The minimum maintainer amount necessary to not put the package on the return list.
    minMaintainers ? 1
  }:
    let
      go = path: maxDepth: packages:
        let
          fun = name: value:
            let
              result = tryEval value;
              path' = path ++ [ name ];
            in
            if ! result.success then []
            else if ! isAttrs result.value then []
            else if isDerivation result.value then
              optional (length (listMaintainers result.value) < minMaintainers) path'
            else if ! (result.value.recurseForDerivations or false) then []
            else go path' (maxDepth - 1) result.value;
        in if maxDepth <= 0 then []
        else concatLists (mapAttrsToList fun packages);
    in go [] maxDepth packages;
}
```
Notably the function of this PR has inverted results: It only includes packages that have enough maintainers.

Other than the implementation, I think `orphans` is the wrong place for this. Notably the other two functions introduced aren't about orphans directly. Instead we should have a more generic derivation-utils.nix like suggested in https://github.com/NixOS/nixpkgs/issues/98422, where this function would fit well.
