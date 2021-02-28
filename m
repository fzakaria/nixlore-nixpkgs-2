From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pydantic: 1.7.3 -> 1.8
Date: Sun, 28 Feb 2021 19:10:45 +0000
Message-ID: <114680.c787505259@nixpkgs.nixlore.dev>
In-Reply-To: <114680@nixpkgs.nixlore.dev>
References: <114680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114680#issuecomment-787505259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114680` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

15 packages built:

- adafruit-ampy
- archivy
- arion
- docker-compose
- paperless
- python37Packages.fastapi
- python37Packages.hypothesis-auto
- python37Packages.pydantic
- python37Packages.python-dotenv
- python38Packages.fastapi
- python38Packages.hypothesis-auto
- python38Packages.pydantic
- python38Packages.python-dotenv
- python39Packages.pydantic
- python39Packages.python-dotenv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

paperless:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/paperless/default.nix:103:7:
```
    |
103 |       license = licenses.gpl3;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: missing-phase-hooks
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/office/paperless/default.nix:66:5:
```
   |
66 |     buildPhase = let
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
warning: missing-phase-hooks
`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/office/paperless/default.nix:82:5:
```
   |
82 |     checkPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
