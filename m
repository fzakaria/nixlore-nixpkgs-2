From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: Make sure to not import module _file's into the store
Date: Tue, 29 Sep 2020 20:52:02 +0000
Message-ID: <99115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99115
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Previously if `_file` was specified by a module:

    trace: warning: The type `types.string' of option `foo' defined in `/nix/store/yxhm2il5yrb92fldgriw0wyqh2kk9qyc-bug.nix' is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.

With this change:

    trace: warning: The type `types.string' of option `foo' defined in `/home/infinisil/src/nixpkgs/bug.nix' is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.

###### Things done

- [x] Tested this with
    ```nix
    with import ./lib;
    evalModules {
      modules = [({ lib, ... }: {
        _file = ./bug.nix;
        options.foo = lib.mkOption {
          type = lib.types.string;
        };
      })];
    }
    ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99115
base-commit: 1063be86e90758b43f49b6ceb1164205bd8100f7
