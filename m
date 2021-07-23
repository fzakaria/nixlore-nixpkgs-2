From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Fri, 23 Jul 2021 20:29:46 +0000
Message-ID: <131271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nixpkgs features this pattern a lot for declaring optional dependencies in package definitions:
```nix
{ enableBar ? true
, bar ? null
}: /* ... */
```
One problem with this is that the `bar ? null` has no effect, because `pkgs.bar` exists (it actually does!), meaning that when this file gets `callPackage`'d, `pkgs.bar` will override the default value. The fact that `? null` is specified can be very confusing.

This is in contrast to `enableBar ? true`, which uses the default of `true`, because `pkgs.enableBar` doesn't exist. However here there's also a problem, because what if at some point in the future `enableBar` _does_ exist? This can mess up the result of this expression, giving errors or wrong results.

This PR implements a very simple fix for these problems: If an argument has a default, the default has to be used, it can't be overridden by an implicit attribute in the scope. Specifically above example will throw this warning:
```
trace: warning: In /nixpkgs/some/path/default.nix, the argument "bar" has a default value (`bar ? <default>`)
which is not allowed because the attribute "bar" exists in the call scope, therefore overriding the default
value. If "bar" should be a package configuration, changeable via `.override { bar = <value>; }`, rename the
argument to something that doesn't already exist. If "bar" should be optional dependency (commonly done
with `bar ? null`), remove the default value and use an argument like `enableFeature ? true` to decide when
to include "bar" as a dependency.
```
This means you'll have to update above example to be
```
{ enableBar ? true
, bar
}: /* ... */
```
And when someone at some point defines `pkgs.enableBar`, a warning will be thrown for that too.

Doing this also has the nice side effects that arguments with defaults are now only used for _package configuration_ and not dependencies. This allows people to easily identify what's configuration and what's a dependency.

The main problem with this change is that it might slow down evaluation too much, since this extra checking is not free, and necessary for every package expression. This could be mitigated by introducing a Nix builtin to handle this (https://github.com/NixOS/nixpkgs/pull/79877 could also benefit from a Nix-native `callPackageWith` implementation)

Ping @adrianparvino @pstn because you [recently](https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$eo_M7_tYIeVYfBXqnJg27IINo-vfE84ru3zEJVhODRg?via=nixos.org&via=matrix.org&via=tchncs.de) ran into such a problem

###### Things done

- [x] Ran `nix-env -qaf .` to see all the current warnings and fix them
- [ ] Checked package sets that aren't evaluated by `nix-env -qaf .` for warnings/errors
- [x] Tested how much this slows down evaluation. 1.8% eval time increase, see https://github.com/NixOS/nixpkgs/pull/131271#issuecomment-990176348

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131271
base-commit: db4dc04466444d22493b38445afbc823687ca779
