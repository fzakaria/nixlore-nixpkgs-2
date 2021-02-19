From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Fri, 19 Feb 2021 09:32:25 +0000
Message-ID: <109841.c781955090@nixpkgs.nixlore.dev>
In-Reply-To: <109841@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#issuecomment-781955090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109841` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

16 packages built:

- powerdns-admin
- python37Packages.flask-seasurf
- python37Packages.flask-sslify
- python37Packages.lima
- python37Packages.python3-saml
- python37Packages.xmlsec
- python38Packages.flask-seasurf
- python38Packages.flask-sslify
- python38Packages.lima
- python38Packages.python3-saml
- python38Packages.xmlsec
- python39Packages.flask-seasurf
- python39Packages.flask-sslify
- python39Packages.lima
- python39Packages.python3-saml
- python39Packages.xmlsec

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

powerdns-admin:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/networking/powerdns-admin/default.nix:80:3:
```
   |
80 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/powerdns-admin/default.nix:84:3:
```
   |
84 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python37Packages.flask-seasurf:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/flask-seasurf/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, buildPythonPackage, flask }:
  |        ^
```
python37Packages.flask-sslify:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/flask-sslify/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchPypi, buildPythonPackage, flask }:
  |        ^
```
python37Packages.python3-saml:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/python3-saml/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, buildPythonPackage, isPy3k,
  |        ^
```
python37Packages.xmlsec:

Unused argument: `stdenv`.
Near pkgs/development/python-modules/xmlsec/default.nix:1:14:
```
  |
1 | { pkgs, lib, stdenv, fetchPypi, buildPythonPackage, pytestCheckHook,
  |              ^
```
python38Packages.flask-seasurf:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/flask-seasurf/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, buildPythonPackage, flask }:
  |        ^
```
python38Packages.flask-sslify:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/flask-sslify/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchPypi, buildPythonPackage, flask }:
  |        ^
```
python38Packages.python3-saml:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/python3-saml/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, buildPythonPackage, isPy3k,
  |        ^
```
python38Packages.xmlsec:

Unused argument: `stdenv`.
Near pkgs/development/python-modules/xmlsec/default.nix:1:14:
```
  |
1 | { pkgs, lib, stdenv, fetchPypi, buildPythonPackage, pytestCheckHook,
  |              ^
```
python39Packages.flask-seasurf:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/flask-seasurf/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, buildPythonPackage, flask }:
  |        ^
```
python39Packages.flask-sslify:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/flask-sslify/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchPypi, buildPythonPackage, flask }:
  |        ^
```
python39Packages.python3-saml:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `stdenv`.
Near pkgs/development/python-modules/python3-saml/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, buildPythonPackage, isPy3k,
  |        ^
```
python39Packages.xmlsec:

Unused argument: `stdenv`.
Near pkgs/development/python-modules/xmlsec/default.nix:1:14:
```
  |
1 | { pkgs, lib, stdenv, fetchPypi, buildPythonPackage, pytestCheckHook,
  |              ^
```
