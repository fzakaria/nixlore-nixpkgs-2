From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.omegaconf: 1.4.1 -> 2.1.0
Date: Thu, 19 Aug 2021 10:28:22 +0000
Message-ID: <134745.c901799011@nixpkgs.nixlore.dev>
In-Reply-To: <134745@nixpkgs.nixlore.dev>
References: <134745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134745#issuecomment-901799011
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134745` at 3263e4d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.hydra
- python38Packages.omegaconf
- python39Packages.hydra
- python39Packages.omegaconf

--------

Result of `nixpkgs-review pr 134745` at 3263e4d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.hydra
- python38Packages.omegaconf
- python39Packages.hydra
- python39Packages.omegaconf

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-omegaconf-2.1.0

Near pkgs/development/python-modules/hydra/default.nix:18:3:
```
   |
18 |   checkInputs = [ pytestCheckHook omegaconf ];
   |   ^
```
Near pkgs/development/python-modules/hydra/default.nix:19:3:
```
   |
19 |   propagatedBuildInputs = [ omegaconf antlr4-python3-runtime ] ++ lib.optional (pythonOlder "3.9") [ importlib-resources ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-omegaconf-2.1.0

Near pkgs/development/python-modules/hydra/default.nix:18:3:
```
   |
18 |   checkInputs = [ pytestCheckHook omegaconf ];
   |   ^
```
Near pkgs/development/python-modules/hydra/default.nix:19:3:
```
   |
19 |   propagatedBuildInputs = [ omegaconf antlr4-python3-runtime ] ++ lib.optional (pythonOlder "3.9") [ importlib-resources ];
   |   ^
```
