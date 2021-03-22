From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cmarkgfm: 0.5.2 -> 0.5.3
Date: Mon, 22 Mar 2021 13:13:02 +0000
Message-ID: <116308.c804050350@nixpkgs.nixlore.dev>
In-Reply-To: <116308@nixpkgs.nixlore.dev>
References: <116308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116308#issuecomment-804050350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116308` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- mnemosyne: log was empty
- python38Packages.apispec: log was empty
- python38Packages.flask-appbuilder: log was empty
- python38Packages.prance: log was empty
- python38Packages.restview: log was empty
- python38Packages.toggl-cli: log was empty
- python39Packages.apispec: log was empty
- python39Packages.flask-appbuilder: log was empty
- python39Packages.prance: log was empty
- python39Packages.restview: log was empty

  45 packages failed to build and are new build failures:

- check_systemd: log was empty
- evdevremapkeys: log was empty
- hwi: log was empty
- (python38Packages.hwi): log was empty
- keepkey_agent: log was empty
- (python38Packages.keepkey_agent): log was empty
- ledger_agent: log was empty
- (python38Packages.ledger_agent): log was empty
- luigi: log was empty
- mailman-web: log was empty
- (python38Packages.mailman-web): log was empty
- python38Packages.ansible-kernel: log was empty
- python38Packages.ansible-runner: log was empty
- python38Packages.bitbox02: log was empty
- python38Packages.cmarkgfm: log was empty
- python38Packages.gtts: log was empty
- python38Packages.jupyter-repo2docker: log was empty
- python38Packages.labelbox: log was empty
- python38Packages.libagent: log was empty
- python38Packages.nagiosplugin: log was empty
- python38Packages.ndjson: log was empty
- python38Packages.pkutils: log was empty
- python38Packages.plugwise: log was empty
- python38Packages.postorius: log was empty
- python38Packages.pygogo: log was empty
- python38Packages.python-daemon: log was empty
- python38Packages.readme: log was empty
- python38Packages.readme_renderer: log was empty
- python38Packages.salmon-mail: log was empty
- python38Packages.semver: log was empty
- trezor_agent: log was empty
- (python38Packages.trezor_agent): log was empty
- python39Packages.bitbox02: log was empty
- python39Packages.cmarkgfm: log was empty
- python39Packages.jupyter-repo2docker: log was empty
- python39Packages.mailman-web: log was empty
- python39Packages.pkutils: log was empty
- python39Packages.plugwise: log was empty
- python39Packages.postorius: log was empty
- python39Packages.pygogo: log was empty
- python39Packages.readme: log was empty
- python39Packages.readme_renderer: log was empty
- python39Packages.semver: log was empty
- sublime-music: log was empty
- terraform-compliance: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.ansible-kernel:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.flask-appbuilder:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gtts:

warning: python-explicit-check-phase
Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/gtts/default.nix:41:3:
```
   |
41 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md

python38Packages.jupyter-repo2docker:

warning: unused-argument
Unused argument: `pyyaml`.
Near pkgs/development/python-modules/jupyter-repo2docker/default.nix:7:3:
```
  |
7 | , pyyaml
  |   ^
```
python38Packages.libagent:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libagent/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.ndjson:

warning: license-missing
Package is missing a license

Near pkgs/development/python-modules/ndjson/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pkutils:

warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pkutils/default.nix:2:3:
```
  |
2 | , pythonOlder
  |   ^
```
python38Packages.postorius:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `mailmanclient`.
Near pkgs/servers/mail/mailman/postorius.nix:2:20:
```
  |
2 | , django-mailman3, mailmanclient, readme_renderer
  |                    ^
```
python38Packages.prance:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `sphinx`.
Near pkgs/development/python-modules/prance/default.nix:12:3:
```
   |
12 | , sphinx
   |   ^
```
python38Packages.pygogo:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pygogo/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
python38Packages.python-daemon:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-daemon/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.readme:

warning: python-explicit-check-phase
Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/readme/default.nix:25:3:
```
   |
25 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.restview:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/restview/default.nix:41:5:
```
   |
41 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.salmon-mail:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/salmon-mail/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.toggl-cli:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pbr-5.5.1

Near pkgs/development/python-modules/toggl-cli/default.nix:38:3:
```
   |
38 |   checkInputs = [ pbr pytest pytestcov pytest-mock faker factory_boy ];
   |   ^
```
Near pkgs/development/python-modules/toggl-cli/default.nix:52:3:
```
   |
52 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/toggl-cli/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonAtLeast, pythonOlder
  |                                       ^
```
python39Packages.flask-appbuilder:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.jupyter-repo2docker:

warning: unused-argument
Unused argument: `pyyaml`.
Near pkgs/development/python-modules/jupyter-repo2docker/default.nix:7:3:
```
  |
7 | , pyyaml
  |   ^
```
python39Packages.mailman-web:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/mail/mailman/web.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pkutils:

warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pkutils/default.nix:2:3:
```
  |
2 | , pythonOlder
  |   ^
```
python39Packages.postorius:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `mailmanclient`.
Near pkgs/servers/mail/mailman/postorius.nix:2:20:
```
  |
2 | , django-mailman3, mailmanclient, readme_renderer
  |                    ^
```
python39Packages.prance:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `sphinx`.
Near pkgs/development/python-modules/prance/default.nix:12:3:
```
   |
12 | , sphinx
   |   ^
```
python39Packages.pygogo:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pygogo/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
python39Packages.readme:

warning: python-explicit-check-phase
Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/readme/default.nix:25:3:
```
   |
25 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.restview:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/restview/default.nix:41:5:
```
   |
41 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

terraform-compliance:

warning: unused-argument
Unused argument: `python3Packages`.
Near pkgs/applications/networking/cluster/terraform-compliance/default.nix:13:3:
```
   |
13 | , python3Packages
   |   ^
```
