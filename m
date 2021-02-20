From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycryptodomex: 3.9.9 -> 3.10.1
Date: Sat, 20 Feb 2021 21:57:04 +0000
Message-ID: <113794.c782755334@nixpkgs.nixlore.dev>
In-Reply-To: <113794@nixpkgs.nixlore.dev>
References: <113794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113794#issuecomment-782755334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113794` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- pepper

  1 package failed to build and are new build failure:

- beets: plain log <https://termbin.com/3ocn>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/78dd00b44e0375666b60e20d8c5adae6/raw/index.html>

68 packages built:

- electrum
- enum4linux-ng
- glances
- gnome-passwordsafe
- ledger_agent (python38Packages.ledger_agent)
- passExtensions.pass-import
- python37Packages.atenpdu
- python37Packages.avion
- python37Packages.csrmesh
- python37Packages.gmusicapi
- python37Packages.gpsoauth
- python37Packages.impacket
- python37Packages.ledger_agent
- python37Packages.ledgerblue
- python37Packages.lsassy
- python37Packages.patator
- python37Packages.pubnub
- python37Packages.pubnubsub-handler
- python37Packages.py-air-control
- python37Packages.py-air-control-exporter
- python37Packages.pycryptodomex
- python37Packages.pyjks
- python37Packages.pyjwkest
- python37Packages.pykeepass
- python37Packages.pysnmp
- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python38Packages.atenpdu
- python38Packages.avion
- python38Packages.brother
- python38Packages.csrmesh
- python38Packages.gmusicapi
- python38Packages.gpsoauth
- python38Packages.impacket
- python38Packages.ledgerblue
- python38Packages.lsassy
- python38Packages.patator
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.py-air-control
- python38Packages.py-air-control-exporter
- python38Packages.pycryptodomex
- python38Packages.pyjks
- python38Packages.pyjwkest
- python38Packages.pykeepass
- python38Packages.pysnmp
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.atenpdu
- python39Packages.avion
- python39Packages.csrmesh
- python39Packages.gmusicapi
- python39Packages.gpsoauth
- python39Packages.impacket
- python39Packages.ledgerblue
- python39Packages.lsassy
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.py-air-control
- python39Packages.py-air-control-exporter
- python39Packages.pycryptodomex
- python39Packages.pyjks
- python39Packages.pyjwkest
- python39Packages.pykeepass
- python39Packages.pysnmp
- qutebrowser
- salt
- tuijam

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

beets:

Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
glances:

Unused argument: `fetchpatch`.
Near pkgs/applications/system/glances/default.nix:1:52:
```
  |
1 | { stdenv, buildPythonApplication, fetchFromGitHub, fetchpatch, isPyPy, lib
  |                                                    ^
```
passExtensions.pass-import:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/pass/extensions/import.nix:25:15:
```
   |
25 |   patches = [ ./0001-Fix-installation-with-Nix.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `pass`.
Near pkgs/tools/security/pass/extensions/import.nix:1:16:
```
  |
1 | { lib, stdenv, pass, fetchFromGitHub, pythonPackages, makeWrapper, fetchpatch }:
  |                ^
```
Unused argument: `fetchpatch`.
Near pkgs/tools/security/pass/extensions/import.nix:1:68:
```
  |
1 | { lib, stdenv, pass, fetchFromGitHub, pythonPackages, makeWrapper, fetchpatch }:
  |                                                                    ^
```
python37Packages.avion:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.gmusicapi:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gmusicapi/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.gpsoauth:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.ledger_agent:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ledger_agent/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.ledgerblue:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.lsassy:

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/lsassy/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
python37Packages.patator:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/patator/default.nix:44:5:
```
   |
44 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pubnub:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:33:3:
```
   |
33 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:26:3:
```
   |
26 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `pyyaml`.
Near pkgs/development/python-modules/pubnub/default.nix:8:3:
```
  |
8 | , pyyaml
  |   ^
```
python37Packages.pycryptodomex:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pycryptodomex/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.pyjks:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pyjwkest:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyjwkest/default.nix:9:3:
```
  |
9 |   meta = {
  |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pykeepass:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pykeepass/default.nix:30:5:
```
   |
30 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pykeepass/default.nix:27:3:
```
   |
27 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pysnmp:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pysnmp/default.nix:18:15:
```
   |
18 |   patches = [ ./setup.py-Fix-the-setuptools-version-check.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.snowflake-connector-python:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''boto3>=1.4.4,<1.16',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''cryptography>=2.5.0,<3.0.0',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''idna<2.10',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''requests<2.24.0',' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:72:3:
```
   |
72 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.snowflake-sqlalchemy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.avion:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.brother:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gmusicapi:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gmusicapi/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gpsoauth:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.ledgerblue:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.lsassy:

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/lsassy/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
python38Packages.patator:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/patator/default.nix:44:5:
```
   |
44 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pubnub:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:33:3:
```
   |
33 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:26:3:
```
   |
26 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `pyyaml`.
Near pkgs/development/python-modules/pubnub/default.nix:8:3:
```
  |
8 | , pyyaml
  |   ^
```
python38Packages.pycryptodomex:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pycryptodomex/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.pyjks:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pyjwkest:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyjwkest/default.nix:9:3:
```
  |
9 |   meta = {
  |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pykeepass:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pykeepass/default.nix:30:5:
```
   |
30 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pykeepass/default.nix:27:3:
```
   |
27 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pysnmp:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pysnmp/default.nix:18:15:
```
   |
18 |   patches = [ ./setup.py-Fix-the-setuptools-version-check.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python38Packages.snowflake-connector-python:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''boto3>=1.4.4,<1.16',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''cryptography>=2.5.0,<3.0.0',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''idna<2.10',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''requests<2.24.0',' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:72:3:
```
   |
72 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.snowflake-sqlalchemy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.avion:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.gmusicapi:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gmusicapi/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.gpsoauth:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.ledgerblue:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.lsassy:

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/lsassy/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
python39Packages.pubnub:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:33:3:
```
   |
33 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:26:3:
```
   |
26 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `pyyaml`.
Near pkgs/development/python-modules/pubnub/default.nix:8:3:
```
  |
8 | , pyyaml
  |   ^
```
python39Packages.pycryptodomex:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pycryptodomex/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.pyjks:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pyjwkest:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyjwkest/default.nix:9:3:
```
  |
9 |   meta = {
  |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pykeepass:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pykeepass/default.nix:30:5:
```
   |
30 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pykeepass/default.nix:27:3:
```
   |
27 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pysnmp:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pysnmp/default.nix:18:15:
```
   |
18 |   patches = [ ./setup.py-Fix-the-setuptools-version-check.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

salt:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/salt/default.nix:29:15:
```
   |
29 |   patches = [ ./fix-libcrypto-loading.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

tuijam:

Unused argument: `youtube-dl`.
Near pkgs/applications/audio/tuijam/default.nix:5:3:
```
  |
5 | , youtube-dl
  |   ^
```
