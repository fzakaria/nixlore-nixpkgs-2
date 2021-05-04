From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Tue, 04 May 2021 04:02:28 +0000
Message-ID: <121643.c831669535@nixpkgs.nixlore.dev>
In-Reply-To: <121643@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#issuecomment-831669535
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121643` at 6aaee73e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- awscli2 <https://gist.github.com/240f43e3ef8e8401e5476931a449ff80>
- python38Packages.awscrt <https://gist.github.com/e66ce0f5471d9a81d977ce9536f8aa3d>
- python39Packages.awscrt <https://gist.github.com/0910ba910ced2c484a21c09f9979a0e0>

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/awscrt/default.nix:23:0:
```
   |
23 |     description = "Python bindings for the AWS Common Runtime";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/awscrt/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121643` at 6aaee73e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- awscli2
- python38Packages.awscrt
- python39Packages.awscrt

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/awscrt/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/awscrt/default.nix:23:0:
```
   |
23 |     description = "Python bindings for the AWS Common Runtime";
   | ^
```
