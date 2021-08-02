From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Introduce `types.raw` and `types.unconditional`
Date: Mon, 02 Aug 2021 20:15:10 +0000
Message-ID: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR contains a number of changes which are related or weakly dependent on each other:
- Fixes the `emptyValue` of `types.listOf`, which should be `[]` not `{}`
- For options that don't have any definitions, but whose type has an `emptyValue`, the `emptyValue` is used instead of throwing an error. Types who have an `emptyValue`:
  - `nullOr`: `null`
  - `attrsOf`: `{}`
  - `listOf`: `[]`
  - `submodule`: `{}`
  - And wrapper types of the above
  This means that it's not necessary anymore to define `default = {}` for `submodules` or `attrsOf` to make it work without any definitions.
- Introduce `types.raw` as a type that doesn't do any nested processing for `mkIf`, `mkForce`, etc. on its values. This is useful when this processing would throw errors or where it would be too expensive (such as with package sets like nixpkgs).
- Use `types.raw` for `_module.args`'s type. This finally fixes https://github.com/NixOS/nixpkgs/issues/53458
- Introduce `types.unconditional <elemType>` as a type, which when used as e.g. `attrsOf (unconditional str)` can replace `lazyAttrsOf str`. This type ensures that conditional `mkIf` definitions can't influence whether the option is defined or not, and therefore make the attribute set values be evaluated lazily. This notably also works with `listOf (unconditional str)`, making the list elements evaluated lazily, which was not possible before.

This is probably the last piece needed before we can finally deprecate `types.attrs` and `types.unspecified`.

Ping @roberth @nbp @danbst @sphaugh

###### Things done

- [x] Write tests
  - [x] For `emptyValue`'s being used
  - [x] For `types.raw`
  - [x] For `types.unconditional <elemType>`
- [x] Write docs
  - [x] For `types.raw`
  - [x] For `types.unconditional <elemType>`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132448
base-commit: ebc8319abfd505028cd2cc39ebe03909da4669fb
