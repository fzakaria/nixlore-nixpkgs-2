From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Wed, 15 Mar 2023 18:33:15 +0000
Message-ID: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

WIP! This function may not be needed in the end because a higher-level abstraction might be better suited.

This PR adds `lib.sources.predicateFilter`, which is like `builtins.{path,filter}` or `lib.sources.cleanSourceWith`, except that it calls the filtering function with relative paths, specifically subpaths, as introduced in https://github.com/NixOS/nixpkgs/pull/205190. It also improves on the interface a bit by not using ordered arguments. The useful `lib.path.subpath.hasPrefix` function is also introduced here, relating to https://github.com/NixOS/nixpkgs/pull/210423. This is more generally related to https://github.com/NixOS/nixpkgs/issues/210426.
```nix
# test.nix
let lib = import <nixpkgs/lib>;
in lib.sources.predicateFilter {
  src = <nixpkgs>;
  predicate = { subpath, ... }:
    let
      included =
        # Include lib/systems recursively
        ## Include all parents of the target directory (but not recursively)
        lib.path.subpath.hasPrefix subpath "lib/systems"
        ## Include all children of the target directory (recursively)
        || lib.path.subpath.hasPrefix "lib/systems" subpath

        # Include a single file from nixos/modules/system/boot/loader
        ## Inclued all parents of the target directory (but not recursively)
        || lib.path.subpath.hasPrefix subpath "nixos/modules/system/boot/loader"
        ## Include the single file that we want (we should have lib.path.subpath.equals instead though)
        || subpath == "./nixos/modules/system/boot/loader/efi.nix";
    in
      if included
      then builtins.trace "Including ${subpath}" true
      else false;
}
```
```
$ nix-instantiate --eval --read-write-mode test.nix -I nixpkgs=$PWD -A outPath
trace: Including ./lib
trace: Including ./lib/systems
trace: Including ./lib/systems/architectures.nix
trace: Including ./lib/systems/default.nix
trace: Including ./lib/systems/doubles.nix
trace: Including ./lib/systems/examples.nix
trace: Including ./lib/systems/flake-systems.nix
trace: Including ./lib/systems/inspect.nix
trace: Including ./lib/systems/parse.nix
trace: Including ./lib/systems/platforms.nix
trace: Including ./nixos
trace: Including ./nixos/modules
trace: Including ./nixos/modules/system
trace: Including ./nixos/modules/system/boot
trace: Including ./nixos/modules/system/boot/loader
trace: Including ./nixos/modules/system/boot/loader/efi.nix
"/nix/store/1n07g9i2ikgdypizxaj9m56m8f18dav2-source"
```
Most notably, as is also the case with all the `lib.path` functions, this function works exactly the same way with the [lazy trees PR](https://github.com/NixOS/nix/pull/6530), despite it causing [breakages for other source filters](https://github.com/NixOS/nix/pull/6530#issuecomment-1470361519).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221361
base-commit: ee70f7c6930cb244f687d83b0d9770bda328a526
