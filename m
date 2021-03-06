From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python_magic: fix build and run tests
Date: Sat, 06 Mar 2021 18:53:13 +0000
Message-ID: <115260.c792021887@nixpkgs.nixlore.dev>
In-Reply-To: <115260@nixpkgs.nixlore.dev>
References: <115260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115260#issuecomment-792021887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115260` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and already failed to build on hydra master:

- python38Packages.geoip2: log was empty
- python38Packages.mocket: log was empty
- python38Packages.sopel: log was empty
- python39Packages.geoip2: log was empty
- python39Packages.mocket: log was empty
- python39Packages.sopel: log was empty

  3 packages failed to build and are new build failures:

- python37Packages.geoip2: log was empty
- python37Packages.mocket: log was empty
- python37Packages.sopel: log was empty

33 packages built:

- alot (python38Packages.alot)
- beancount (python38Packages.beancount)
- diffoscope
- fava
- ledger2beancount
- mautrix-telegram
- python37Packages.alot
- python37Packages.beancount
- python37Packages.beancount_docverif
- python37Packages.django-versatileimagefield
- python37Packages.pushbullet
- python37Packages.pysnow
- python37Packages.python_magic
- python37Packages.relatorio
- python37Packages.trytond
- python38Packages.beancount_docverif
- python38Packages.django-versatileimagefield
- python38Packages.pushbullet
- python38Packages.pysnow
- python38Packages.python_magic
- python38Packages.relatorio
- trytond (python38Packages.trytond)
- python39Packages.alot
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.django-versatileimagefield
- python39Packages.pushbullet
- python39Packages.python_magic
- python39Packages.relatorio
- python39Packages.trytond
- s3cmd
- steck
- weechatScripts.weechat-matrix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

alot:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/alot/default.nix:66:5:
```
   |
66 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/alot/default.nix:1:53:
```
  |
1 | { lib, buildPythonPackage, python, fetchFromGitHub, fetchpatch, isPy3k
  |                                                     ^
```
