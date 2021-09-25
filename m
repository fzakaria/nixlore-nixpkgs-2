From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-filter: 2.4.0 -> 21.1
Date: Sat, 25 Sep 2021 04:56:06 +0000
Message-ID: <139380.c927010939@nixpkgs.nixlore.dev>
In-Reply-To: <139380@nixpkgs.nixlore.dev>
References: <139380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139380#issuecomment-927010939
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139380` at d17b2a7e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- paperless-ng <https://gist.github.com/77e005713026ea7d14564af0a1435a33>

  2 packages built successfully:

- python38Packages.django-filter
- python39Packages.django-filter

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Django-2.2.24

Near pkgs/development/python-modules/django-filter/default.nix:21:3:
```
   |
21 |   checkInputs = [ djangorestframework django mock ];
   |   ^
```
Near pkgs/development/python-modules/django-filter/default.nix:17:3:
```
   |
17 |   propagatedBuildInputs = [ django ];
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-filter/default.nix:29:0:
```
   |
29 |     description = "Reusable Django application for allowing users to filter querysets dynamically";
   | ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-Django-2.2.24

Near pkgs/development/python-modules/django-filter/default.nix:21:3:
```
   |
21 |   checkInputs = [ djangorestframework django mock ];
   |   ^
```
Near pkgs/development/python-modules/django-filter/default.nix:17:3:
```
   |
17 |   propagatedBuildInputs = [ django ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139380` at d17b2a7e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- paperless-ng <https://gist.github.com/8b4de3923f8f86e19417637984a96127>

  2 packages built successfully:

- python38Packages.django-filter
- python39Packages.django-filter

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Django-2.2.24

Near pkgs/development/python-modules/django-filter/default.nix:21:3:
```
   |
21 |   checkInputs = [ djangorestframework django mock ];
   |   ^
```
Near pkgs/development/python-modules/django-filter/default.nix:17:3:
```
   |
17 |   propagatedBuildInputs = [ django ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-Django-2.2.24

Near pkgs/development/python-modules/django-filter/default.nix:21:3:
```
   |
21 |   checkInputs = [ djangorestframework django mock ];
   |   ^
```
Near pkgs/development/python-modules/django-filter/default.nix:17:3:
```
   |
17 |   propagatedBuildInputs = [ django ];
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-filter/default.nix:29:0:
```
   |
29 |     description = "Reusable Django application for allowing users to filter querysets dynamically";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
