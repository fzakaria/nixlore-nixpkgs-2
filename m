From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Sat, 06 Mar 2021 02:38:57 +0000
Message-ID: <115197.c791846095@nixpkgs.nixlore.dev>
In-Reply-To: <115197@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#issuecomment-791846095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115197` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- poke
- profanity

  3 packages failed to build and already failed to build on hydra master:

- python37Packages.google-api-python-client: log was empty
- python38Packages.google-api-python-client: log was empty
- thefuck: log was empty

  10 packages failed to build and are new build failures:

- python37Packages.bpython: log was empty
- python37Packages.curtsies: log was empty
- python37Packages.pyte: plain log <https://termbin.com/lkdg>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/c0587ed06916e4dd78b3ec3f8513152c/raw/index.html>
- python38Packages.bpython: log was empty
- python38Packages.curtsies: log was empty
- python38Packages.pyte: plain log <https://termbin.com/jdd3>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/0d581dbc97932d5ed3d470483f800031/raw/index.html>
- python39Packages.bpython: log was empty
- python39Packages.curtsies: log was empty
- python39Packages.pyte: plain log <https://termbin.com/0nvm>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/97ca53e7b09fb7fa4277cf5db76fc549/raw/index.html>
- termtosvg: log was empty

19 packages built:

- arachne-pnr
- bootil
- dejagnu
- expect
- gmad
- gti
- haskellPackages.nix-output-monitor
- http-prompt
- httpie
- monotone
- nix-output-monitor
- pkgdiff
- python37Packages.googleapis-common-protos
- python38Packages.googleapis-common-protos
- python39Packages.google-api-python-client
- python39Packages.googleapis-common-protos
- safe-rm
- wdiff
- wrangler

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bootil:

warning: attribute-typo
A likely typo in `premakefile` argument was found, did you mean `makefile`?

Near pkgs/development/libraries/bootil/default.nix:31:3:
```
   |
31 |   premakefile = "projects/premake4.lua";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

dejagnu:

warning: EvalError
Cannot evaluate attribute ‘dejagnu’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

expect:

warning: EvalError
Cannot evaluate attribute ‘expect’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

gmad:

warning: EvalError
Cannot evaluate attribute ‘gmad’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

gti:

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

haskellPackages.nix-output-monitor:

warning: EvalError
Cannot evaluate attribute ‘haskellPackages.nix-output-monitor’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

monotone:

warning: EvalError
Cannot evaluate attribute ‘monotone’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

nix-output-monitor:

warning: EvalError
Cannot evaluate attribute ‘nix-output-monitor’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

pkgdiff:

warning: EvalError
Cannot evaluate attribute ‘pkgdiff’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

python37Packages.bpython:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.google-api-python-client:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/google-api-python-client/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.googleapis-common-protos:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/googleapis-common-protos/default.nix:6:3:
```
  |
6 | , pytestCheckHook
  |   ^
```
python37Packages.pyte:

build log of '/nix/store/l8g573qn2bzwspfwpzn6dqj61hf0na8j-python3.7-pyte-0.8.0' is not available
error: --- Error --- nix
build log of '/nix/store/l8g573qn2bzwspfwpzn6dqj61hf0na8j-python3.7-pyte-0.8.0' is not available
When evaluating attribute ‘python37Packages.pyte’:
warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyte/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.bpython:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.google-api-python-client:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/google-api-python-client/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.googleapis-common-protos:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/googleapis-common-protos/default.nix:6:3:
```
  |
6 | , pytestCheckHook
  |   ^
```
python38Packages.pyte:

build log of '/nix/store/2xb9yi2qhx6jfpgfv76mcn61ck441f2a-python3.8-pyte-0.8.0' is not available
error: --- Error --- nix
build log of '/nix/store/2xb9yi2qhx6jfpgfv76mcn61ck441f2a-python3.8-pyte-0.8.0' is not available
When evaluating attribute ‘python38Packages.pyte’:
warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyte/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.bpython:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.google-api-python-client:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/google-api-python-client/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.googleapis-common-protos:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/googleapis-common-protos/default.nix:6:3:
```
  |
6 | , pytestCheckHook
  |   ^
```
python39Packages.pyte:

build log of '/nix/store/wm4m8spdys9a56n4m9aawl3p4s9pzqk6-python3.9-pyte-0.8.0' is not available
error: --- Error --- nix
build log of '/nix/store/wm4m8spdys9a56n4m9aawl3p4s9pzqk6-python3.9-pyte-0.8.0' is not available
When evaluating attribute ‘python39Packages.pyte’:
warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyte/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

safe-rm:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/safe-rm/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

wdiff:

warning: EvalError
Cannot evaluate attribute ‘wdiff’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.

wrangler:

warning: EvalError
Cannot evaluate attribute ‘wrangler’ in ‘/nix/store/im2yvpgaqr622y2vj2ljc2jwxavsrv1h-nixpkgs’.
