From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Sun, 06 Jun 2021 16:36:27 +0000
Message-ID: <125973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixos/tests/test-driver: cleanup nix expression

---

Less nesting, where that improves readability. More nesteing, where
that improves readability, but most importantly:

Expose individual functions separately so that they can be more easily
built directly, eg.:

`nix build --impure --expr '(import ./testing-python.nix {system = builtins.currentSystem;}).mkTestDriver'`

Things done:

- factor `mkDriver` out of `makeTest` to clarify the different API-Levels (`makeTest` is a wrapper for test consumption that implements a attrset that satisfies external contracts, while `mkDriver` is a "convenience" script wrapper for `mkTestDriver`)
- fix the script name to `"nixos-test-driver"` (cosmetics to avoid it is reported as `.nixos-test-driver-wrapped`)
- `driver-exports` -> `driver-symbols` (that's what they are)
- simplify a bit conditional logic via "defaults over conditionals" (regarding `virtualisation.qemu.package`)

---
(this is an addition to https://github.com/NixOS/nixpkgs/pull/125971, which is merged)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125973
base-commit: eb971d2e926cf8da0c423d8a1aefa683fadbdef7
