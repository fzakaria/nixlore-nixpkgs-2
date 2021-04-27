From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.PyGithub: 1.54.1 -> 1.55
Date: Tue, 27 Apr 2021 11:05:26 +0000
Message-ID: <120847.c827522300@nixpkgs.nixlore.dev>
In-Reply-To: <120847@nixpkgs.nixlore.dev>
References: <120847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120847#issuecomment-827522300
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120847` at accee089 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- cligh <https://gist.github.com/08fb84b091e291c01b666753c6012798>
- mathlibtools <https://gist.github.com/8960cd2026d22ca808fc1152a7db4f04> (python38Packages.mathlibtools)
- python38Packages.PyGithub <https://gist.github.com/dd65b3ec938b8e0d96da8a57ee469904>
- python38Packages.criticality-score <https://gist.github.com/13ea0bfe1aafb65a4a8bd531373320d8>
- python38Packages.howdoi <https://gist.github.com/0dd74c2954f7f15b6c36527f040747bf>
- python38Packages.keep <https://gist.github.com/9bbedd0d8021906811f6b64a076e901b>
- python39Packages.PyGithub <https://gist.github.com/c448896203e15edddc74223067d57701>
- python39Packages.criticality-score <https://gist.github.com/c87f3d84ba891ae865c4a90f6dca0288>
- python39Packages.howdoi <https://gist.github.com/82bae8a54e8a26e1e6097a44e9aa3e72>
- python39Packages.keep <https://gist.github.com/6f4c16aff5a96a319a4d5d6ec9220fe2>
- python39Packages.mathlibtools <https://gist.github.com/27dd49bb605dced65158215eb6f279aa>
- sourcehut.dispatchsrht <https://gist.github.com/d7316626aa437bacef20643699175bf2>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyGithub/default.nix:35:5:
```
   |
35 |     license = licenses.gpl3;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyGithub/default.nix:33:0:
```
   |
33 |     description = "A Python (2 and 3) library to access the GitHub API v3";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120847` at b95fc987 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.criticality-score <https://gist.github.com/0da8eeeca9abf009fb621ad44223ebac>
- python39Packages.criticality-score <https://gist.github.com/35b13d8b5956459e58e078388a6c036d>

  10 packages built successfully:

- cligh
- mathlibtools (python38Packages.mathlibtools)
- python38Packages.PyGithub
- python38Packages.howdoi
- python38Packages.keep
- python39Packages.PyGithub
- python39Packages.howdoi
- python39Packages.keep
- python39Packages.mathlibtools
- sourcehut.dispatchsrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
