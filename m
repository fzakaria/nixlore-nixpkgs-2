From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snitun: 0.21.0 -> 0.27.0
Date: Wed, 09 Jun 2021 05:42:08 +0000
Message-ID: <126279.c857393933@nixpkgs.nixlore.dev>
In-Reply-To: <126279@nixpkgs.nixlore.dev>
References: <126279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126279#issuecomment-857393933
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126279` at a4e9f9f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/3b52063fde6a068fbee0aec4d9a353b4>
- python38Packages.hass-nabucasa <https://gist.github.com/1aba3c332b4b6784ac3e43b81e77bdbb>
- python39Packages.hass-nabucasa <https://gist.github.com/aff775b9122ee8121deb49fe40f7cbb9>

  2 packages built successfully:

- python38Packages.snitun
- python39Packages.snitun

  2 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/snitun/default.nix:1:36:
```
  |
1 | { lib, stdenv, buildPythonPackage, python, fetchFromGitHub
  |                                    ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/snitun/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
