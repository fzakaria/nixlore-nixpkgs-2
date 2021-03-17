From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fipy: 3.4.1 -> 3.4.2.1
Date: Wed, 17 Mar 2021 10:08:48 +0000
Message-ID: <116567.c800959102@nixpkgs.nixlore.dev>
In-Reply-To: <116567@nixpkgs.nixlore.dev>
References: <116567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116567#issuecomment-800959102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116567` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python38Packages.fipy
- python39Packages.fipy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.fipy:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- gmsh-4.8.0

Near pkgs/development/python-modules/fipy/default.nix:45:5:
```
   |
45 |     checkInputs = not_darwin_inputs;
   |     ^
```
Near pkgs/development/python-modules/fipy/default.nix:33:5:
```
   |
33 |     propagatedBuildInputs = [
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: unused-argument
Unused argument: `fetchPypi`.
Near pkgs/development/python-modules/fipy/default.nix:3:3:
```
  |
3 | , fetchPypi
  |   ^
```
