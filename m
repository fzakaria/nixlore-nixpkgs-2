From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Wed, 08 Dec 2021 18:24:43 +0000
Message-ID: <149689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
By introducing `types.optionType` and using it for `freeformType`, we can fix https://github.com/NixOS/nixpkgs/issues/132085, making sure that the declaration location of submodules in `freeformType`s are shown in the manual, because this new type properly propagates file locations.

In addition however, this also allows declaring multiple `freeformType`s using the normal type merging behavior which can merge submodules together.

This also removes awkwardness regarding what type the option `freeformType` should be.

Ping @ncfavier, thanks for the issue!
Ping @roberth for review

###### Things done

- [x] Built the NixOS manual using `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and verified that the option `services.wordpress.<name>.package` newly shows where it was declared.
- [x] Added tests for:
  - [x] `freeformType` submodules having declaration locations
  - [x] Being able to specify multiple `freeformType`s and them being merged together

---
GitHub: https://github.com/NixOS/nixpkgs/pull/149689
base-commit: 18bd82edcc752d6a0e6cce1401ba0c81353a03ca
