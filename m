From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.djangorestframework: 3.11.2 -> 3.12.2
Date: Thu, 31 Dec 2020 20:05:17 +0000
Message-ID: <108030.c753073084@nixpkgs.nixlore.dev>
In-Reply-To: <108030@nixpkgs.nixlore.dev>
References: <108030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108030#issuecomment-753073084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108030` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

22 packages built:

- mailman-web (python38Packages.mailman-web)
- paperless
- python37Packages.django-rest-auth
- python37Packages.djangorestframework
- python37Packages.djangorestframework-jwt
- python37Packages.djangorestframework-simplejwt
- python37Packages.drf-yasg
- python37Packages.hyperkitty
- python37Packages.mailman-web
- python38Packages.django-rest-auth
- python38Packages.djangorestframework
- python38Packages.djangorestframework-jwt
- python38Packages.djangorestframework-simplejwt
- python38Packages.drf-yasg
- python38Packages.hyperkitty
- python39Packages.django-rest-auth
- python39Packages.djangorestframework
- python39Packages.djangorestframework-jwt
- python39Packages.djangorestframework-simplejwt
- python39Packages.drf-yasg
- python39Packages.hyperkitty
- python39Packages.mailman-web

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

paperless.log:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/paperless/default.nix:103:7:
```
    |
103 |       license = licenses.gpl3;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
[1;33mwarning: missing-phase-hooks[0m
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/office/paperless/default.nix:66:5:
```
   |
66 |     buildPhase = let
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
[1;33mwarning: missing-phase-hooks[0m
`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/office/paperless/default.nix:82:5:
```
   |
82 |     checkPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python37Packages.drf-yasg.log:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.drf-yasg.log:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.drf-yasg.log:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
