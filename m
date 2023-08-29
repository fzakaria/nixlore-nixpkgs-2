From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs-check-by-name: Remove case-sensitive duplicate path from tree
Date: Tue, 29 Aug 2023 20:33:37 +0000
Message-ID: <252210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252210
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The channel updates are [blocked](https://hydra.nixos.org/build/233371356/nixlog/1) because https://github.com/NixOS/nixpkgs/pull/250885 added a case-sensitive duplicate path to the tree:

```
Files in nixpkgs must not vary only by case
The offending paths:
[...]/pkgs/test/nixpkgs-check-by-name/tests/case-sensitive-duplicate-package/pkgs/by-name/fo/foO
[...]/pkgs/test/nixpkgs-check-by-name/tests/case-sensitive-duplicate-package/pkgs/by-name/fo/foo
```

This removes the duplicate and generates the file dynamically for the tests instead.

## Things done
- [x] `nix-build -A tests.nixpkgs-check-by-name` on `x86_64-linux`
- [x] `nix-build pkgs/top-level/release.nix -A tarball` (up the point where it failed before, doesn't fail anymore there)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252210
base-commit: 756f3c3dd480d89588f2c3b7321d03aa73eb0bc1
