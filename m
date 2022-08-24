From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Types: add optional attributes that represent Enum, Bounded, Show equivalents
Date: Wed, 24 Aug 2022 13:02:12 +0000
Message-ID: <188171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188171
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

A Nixpkgs `types` type can be thought of as a combination of, in Haskell terminology (I'll explain), a type `t` together with an instance `Semigroup t`, representing the merging capability.
Similarly, more type class instances could be added to the types. This will enable some new use cases.

The difference between a Haskell type class and OOP-style classes is that the methods are carried by the type rather than by the object. There's not much more to it and we can forget Haskell now :).

Rather than extending all types, I propose we add the instance attributes only to the types that implement them. Example:

```nix
# lib
{
  types.bool = mkOptionType {
    # ...
  } // {
    enumerated = [ false true ];
    show = lib.boolToString;
  };
}
```

As an example of a use case, this allows the following module to be generalized (added as part of #176557)

Original:

```
  { config, ... }: {
    options = {
      isBool = lib.mkOption {
        type = types.bool;
        default = false;
        description = ''
          Convenience option to define the choices as `true` and `false`.

          Equivalent to

          ```nix
          choice.true.value = true;
          choice.false.value = false;
          ```
        '';
      };
    };
    config = lib.mkIf config.isBool {
      choice.true.value = true;
      choice.false.value = false;
    };
  }
```

Generalized:

```
  { config, ... }: {
    options = {
      type = lib.mkOption {
        type = types.typeWithClasses ["enumerated" "show"];
        default = false;
        description = ''
          Convenience option to define the choices via a type's known values.

          `type = types.bool` is equivalent to

          ```nix
          choice.true.value = true;
          choice.false.value = false;
          ```
        '';
      };
    };
    config = {
      choice = genAttrs (config.type.enumerated) (v: t.show v);
    };
  }
```

This allows more types to be supported by this feature. For example (pseudocode):

 - `bool`
 - `nullOr bool`
 - `enum`
 - `either bool enum`
 - `oneOf`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188171
