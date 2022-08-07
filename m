From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.doit: 0.35.0 -> 0.36.0
Date: Sun, 07 Aug 2022 09:29:09 +0000
Message-ID: <183087.c1207367438@nixpkgs.nixlore.dev>
In-Reply-To: <183087@nixpkgs.nixlore.dev>
References: <183087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183087#issuecomment-1207367438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 183087` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- zerobin

10 packages built:

- doit (python310Packages.doit)
- python310Packages.Nikola
- python310Packages.configclass
- python310Packages.doit-py
- python310Packages.mergedict
- python39Packages.Nikola
- python39Packages.configclass
- python39Packages.doit
- python39Packages.doit-py
- python39Packages.mergedict

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python39Packages.doit:

got build log for '/nix/store/6iq2dczfl479n7101ib8sanw9s23wr09-python3.9-doit-0.36.0' from 'daemon'
When evaluating attribute ‘python39Packages.doit’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-cloudpickle-2.1.0

Near pkgs/development/python-modules/doit/default.nix:37:3:
```
   |
37 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/doit/default.nix:30:3:
```
   |
30 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
