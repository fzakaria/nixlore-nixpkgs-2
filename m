From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gssapi: 1.6.10 -> 1.6.12
Date: Mon, 01 Mar 2021 11:21:49 +0000
Message-ID: <114702.c787872625@nixpkgs.nixlore.dev>
In-Reply-To: <114702@nixpkgs.nixlore.dev>
References: <114702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114702#issuecomment-787872625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114702` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

9 packages built:

- python37Packages.aioasuswrt
- python37Packages.asyncssh
- python37Packages.gssapi
- python38Packages.aioasuswrt
- python38Packages.asyncssh
- python38Packages.gssapi
- python39Packages.aioasuswrt
- python39Packages.asyncssh
- python39Packages.gssapi

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.gssapi:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gssapi/default.nix:74:3:
```
   |
74 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-six-1.15.0

Near pkgs/development/python-modules/gssapi/default.nix:50:3:
```
   |
50 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/gssapi/default.nix:41:3:
```
   |
41 |   propagatedBuildInputs =  [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

Please remove six from checkInputs.
