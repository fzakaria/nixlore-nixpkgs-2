From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Improved submodule `name` passing
Date: Mon, 07 Sep 2020 17:27:49 +0000
Message-ID: <97378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Submodules receive the `name` argument which tells them which attribute they are defined under. E.g.
```nix
{ lib, ... }: {
  options.foo = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
      options.name = lib.mkOption { default = name; };
    }));
  };
  config.foo.bar = {};
}
```

This makes the `foo` option evaluate to `{ bar = { name = "bar"; }; }`

However there are also some problems with this, namely (hah):
1. If the submodule isn't defined under an `attrsOf`, the `name` isn't relevant at all. E.g.
    ```nix
    { lib, ... }: {
      options.foo = lib.mkOption {
        type = lib.types.submodule ({ name, ... }: {
          options.name = lib.mkOption { default = name; };
        });
      };
      config.foo = {};
    }
    ```

    makes the `foo` option evaluate to `{ name = "foo"; }`. This isn't useful at all since the name is just the option name, which you can already know without this.
2. If the submodule is defined under multiple `attrsOf`, the `name` only tells you about the latest one. E.g.
    ```nix
    { lib, ... }: {
      options.foo = lib.mkOption {
        type = lib.types.attrsOf (lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
          options.name = lib.mkOption { default = name; };
        })));
      };
      config.foo.bar.baz = {};
    }
    ```
    makes the `foo` option evaluate to `{ bar = { baz = { name = "baz"; }; }; }`. You can see that the submodule doesn't get the information that it's under the `bar` attribute.

This changes fixes both of these problems by:
- Pointing `name` to the _last_ relevant attribute the submodule is defined under, if any. For problem 1 this means that you now get an error that the `name` argument isn't passed. Or if the submodule was defined in a deeper attribute set, it would return the attribute name of it, instead of the option name. This is backwards incompatible for submodules that relied on the option name it's defined under to change its behavior, but I think that's fine, because that isn't the intended use of `name`.
- Exposing _all_ attributes a submodule is defined under via the `names` argument, which contains them in _reverse_ order. For problem 2 this means that `names` gives you `[ "baz" "bar" ]`. This is in reverse such that a static list index can be used to access elements, since the list can be arbitrarily long depending on where the submodule is evaluated.

Ping @roberth

@rycee You'll be able to remove this workaround with this change: https://github.com/nix-community/home-manager/blob/249650a07ee2d949fa599f3177a8c234adbd1bee/modules/lib/types-dag.nix#L24-L28

###### Things done

- [x] Added a test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97378
base-commit: a95bf523fcaeba58e93fdf27c3ee7dc5911beb8b
