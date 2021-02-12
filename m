From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Cleanups and maintainerships collection
Date: Fri, 12 Feb 2021 19:00:36 +0000
Message-ID: <112855.c778387430@nixpkgs.nixlore.dev>
In-Reply-To: <112855@nixpkgs.nixlore.dev>
References: <112855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112855#issuecomment-778387430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112855` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- btrbk
- udiskie

  1 package failed to build and already failed to build on hydra master:

- diffoscope: log was empty

  3 packages failed to build and are new build failures:

- python37Packages.nmigen-boards: log was empty
- python38Packages.nmigen-boards: log was empty
- python39Packages.nmigen-boards: log was empty

36 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- ccache
- ccacheStdenv
- cdimgtools
- cod
- colordiff
- du-dust
- duf
- flexget
- gron
- img2pdf (python38Packages.img2pdf)
- knightos-genkfs
- knightos-kimg
- knightos-mktiupgrade
- pkgdiff
- pup
- python37Packages.img2pdf
- python37Packages.pikepdf
- python37Packages.python-xmp-toolkit
- python37Packages.transmissionrpc
- python37Packages.yq
- python38Packages.pikepdf
- python38Packages.python-xmp-toolkit
- python38Packages.transmissionrpc
- yq (python38Packages.yq)
- python39Packages.img2pdf
- python39Packages.pikepdf
- python39Packages.python-xmp-toolkit
- python39Packages.transmissionrpc
- python39Packages.yq
- ranger
- rep
- sourceHighlight
- tig
- wdiff

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

img2pdf:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.img2pdf:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/img2pdf/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.img2pdf:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/img2pdf/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

ranger:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'ranger/data/scope.sh'
substituteStream(): WARNING: pattern '/usr/share' doesn't match anything in file 'doc/config/rc.conf'
```
Please check the offending substituteInPlace for typos or changes in source.
