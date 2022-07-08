From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: better error when trying to order submodules and optionTypes
Date: Fri, 08 Jul 2022 11:52:05 +0000
Message-ID: <180701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180701
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following contrived example:

```nix
with lib; (evalModules {
  modules = [ {
    options.foo = mkOption {
      type = types.submodule { };
    };
    config.foo = mkBefore { };
  } ];
}).config.foo
```

currently fails with `error: anonymous function at nixpkgs/lib/types.nix:608:33 called with unexpected argument 'priority'`.

This is because `sortProperties` adds a `priority` attribute to `mkOrder`ed definitions for sorting purposes, but some consumers (here the `submodule` `merge` function) only expect `value` and `file` attributes.

While there is usually no reason to use ordering on submodule definitions, there is no reason it should fail either.

The other solution would be to discard the `priority` after `sortProperties` is done sorting, but I think it's more future-proof to allow definition values to come with arbitrary metadata.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180701
base-commit: cfc65cc39be0ec25366648620edbc130fa89cbb7
