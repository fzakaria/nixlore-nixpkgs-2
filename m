From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Fri, 23 Apr 2021 22:58:03 +0000
Message-ID: <120453.c825983025@nixpkgs.nixlore.dev>
In-Reply-To: <120453@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#issuecomment-825983025
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120453` at 6dacc710 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.pysvg-py3 <https://gist.github.com/b19f7522e1c8b6a2fadc4ac6b6ce5dfc>
- python39Packages.pysvg-py3 <https://gist.github.com/d7dc11bd2d93c39467076aa965f849aa>
- timeline <https://gist.github.com/9c250d6a0d11d2dde6e2853e3ed7633a>

  2 packages built successfully:

- python38Packages.humblewx
- python39Packages.humblewx

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/humblewx/default.nix:34:0:
```
   |
34 |     description = "Library that simplifies creating user interfaces with wxPython";
   | ^
```
- warning: python-inconsistent-interpreters <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-inconsistent-interpreters.md>

Between buildPythonPackage and propagatedBuildInputs, this derivation seems
to be simultaneously trying to use packages from multiple different Python package sets.
Mixing package sets like this is not supported.

Detected Python packages:

- python3-3.8.8
- python3-3.9.2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120453` at 6dacc710 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.pysvg-py3 <https://gist.github.com/972949b283523224fbce5816304cefab>
- python39Packages.pysvg-py3 <https://gist.github.com/4062e8334782b80790e172b50a4ce2ab>
- timeline <https://gist.github.com/e487d798b174ef6399d5c1dc06a72737>

  2 packages built successfully:

- python38Packages.humblewx
- python39Packages.humblewx

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/humblewx/default.nix:34:0:
```
   |
34 |     description = "Library that simplifies creating user interfaces with wxPython";
   | ^
```
- warning: python-inconsistent-interpreters <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-inconsistent-interpreters.md>

Between buildPythonPackage and propagatedBuildInputs, this derivation seems
to be simultaneously trying to use packages from multiple different Python package sets.
Mixing package sets like this is not supported.

Detected Python packages:

- python3-3.8.8
- python3-3.9.2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120453` at 88535b69 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.humblewx
- python38Packages.pysvg-py3
- python39Packages.humblewx
- python39Packages.pysvg-py3
- timeline
