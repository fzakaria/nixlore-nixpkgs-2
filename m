From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Fri, 23 Apr 2021 03:09:12 +0000
Message-ID: <120289.c825354485@nixpkgs.nixlore.dev>
In-Reply-To: <120289@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#issuecomment-825354485
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120289` at d7ce1b1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mpdevil
- python38Packages.notify-py
- python38Packages.toggl-cli

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'loguru==0.4.1' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/notify-py/default.nix:36:0:
```
   |
36 |     description = "Python Module for sending cross-platform desktop notifications on Windows, macOS, and Linux.";
   | ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- which-2.21
- alsa-utils-1.2.4
- libnotify-0.7.9

Near pkgs/development/python-modules/notify-py/default.nix:23:3:
```
   |
23 |   checkInputs = [ pytest which ]
   |   ^
```
Near pkgs/development/python-modules/notify-py/default.nix:20:3:
```
   |
20 |   propagatedBuildInputs = [ loguru which ]
   |   ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/notify-py/default.nix:26:3:
```
   |
26 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 120289` at d7ce1b1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mpdevil
- python38Packages.notify-py
- python38Packages.toggl-cli

  3 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/notify-py/default.nix:26:3:
```
   |
26 |   checkPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'loguru==0.4.1' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/notify-py/default.nix:36:0:
```
   |
36 |     description = "Python Module for sending cross-platform desktop notifications on Windows, macOS, and Linux.";
   | ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- which-2.21
- alsa-utils-1.2.4
- libnotify-0.7.9

Near pkgs/development/python-modules/notify-py/default.nix:23:3:
```
   |
23 |   checkInputs = [ pytest which ]
   |   ^
```
Near pkgs/development/python-modules/notify-py/default.nix:20:3:
```
   |
20 |   propagatedBuildInputs = [ loguru which ]
   |   ^
```
