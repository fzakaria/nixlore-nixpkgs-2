From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python.withPackages`: check lambda list consists only of derivations and error otherwise
Date: Wed, 01 Jul 2020 06:47:53 +0000
Message-ID: <91916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91916
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Present an error in case `foo` in `python.withPackages(ps: foo)` contains items that are not a derivation (or maybe also `null`).

While working with flakes, having a flake named `foo` (`outputs = { nixpkgs, foo, }:`) that provides a Python package `foo`, the method of writing `python.withPackages(ps: with ps; [ foo ])` builds a derivation but does not include the package `foo`, because what was actually included was the `flake` input. Fooled by `with ...;`!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91916
