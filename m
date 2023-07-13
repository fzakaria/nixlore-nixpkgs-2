From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Function defaults don't work for module arguments
Date: Thu, 13 Jul 2023 16:36:34 +0000
Message-ID: <243303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243303
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Consider a module:
```nix
{ a ? false, ... }: {
  # ... use a ...
}
```
It does not work as expected when the module argument `a` is unset.
Any use of `a` will throw an error rather than return the value `false`.

### Steps To Reproduce

Consider the example in https://github.com/NixOS/nixpkgs/pull/243139, and remove the `_module.args` definition.

### Expected behavior

Either default arguments just work, or an error is raised that explains the problem and provides an alternative.
Making it "just work" is not feasible without adding another Nix builtin, so I propose that we check that module arguments don't have a default value. At first we can throw a warning, and later we make it an error.

#243139 has more context.

### Screenshots

### Additional context

- #243139 adds a test for the part that does work.

### Notify maintainers

@infinisil

### Metadata

Relevant in all Nix versions, and certainly up to Nix <= 2.17 as of writing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243303
