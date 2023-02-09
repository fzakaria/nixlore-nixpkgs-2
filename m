From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module system: detect and report erroneous diamond dependency
Date: Thu, 09 Feb 2023 11:21:59 +0000
Message-ID: <215496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215496
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A correct diamond dependency looks like this
```
    A
  /   \         |  depends on; module A depends on B, etc
 B     C        v
  \   / 
    D
```
The module system handles that just fine, deduplicating `D`, based on `key` or imported file name.

However, in a more distributed setting, it may happen that the intermediate dependencies don't reference the same version of `D`.
```
    A
  /   \ 
 B     C
 |     | 
 D1    D2
```
Depending on the contents of `D1` and the very similar `D2`, this may or may not result in an error.
Specifically, this is a bug when `D1` and `D2` happen to be mergeable at the module system level, but not in practice; for example if both add package `d` to an list of packages to be added to a single environment.

In other cases, where the definitions can not be merged, the problem is merely a hard to understand error message. The error will be about some specific option, whereas the root causes is `D1` and `D2` were expected to be the same, but were not.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use the module system in a distributed context, such as flakes
2. Have a common flake that multiple other flakes will want to use in their modules
3. Combine those other flakes into a single configuration; forget to use `follows`, or run into the flakes bug where updates don't propagate the way they should.

### Expected behavior

A clear error message describing the root cause: `D1` and `D2` were expected to be the same module but were not. Also suggest a solution or link to a document that explains it.

### Towards a solution

It _seems_ that we don't have the right data to act on this today. A module can declare its "role" (`D` in the example) with `key`, but the deduplication logic can't detect the conflict, because `file` could refer to `B` or `C` when `D` happens to be an "anonymous module with key". Maybe this is a module system implementation artifact and not a consequence of the established syntax for modules and therefore solvable entirely within the context of the current module system <-> module interface, but I'm not sure about it.

### Screenshots

### Additional context

 - https://github.com/hercules-ci/flake-parts/issues/104
 - https://github.com/NixOS/nix/issues/5570

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215496
