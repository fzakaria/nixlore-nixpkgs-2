From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.0.6 -> 1.1.2
Date: Fri, 04 Jun 2021 04:07:15 +0000
Message-ID: <125606.c854342354@nixpkgs.nixlore.dev>
In-Reply-To: <125606@nixpkgs.nixlore.dev>
References: <125606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125606#issuecomment-854342354
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125606` at be20d1a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- brise <https://gist.github.com/7170d1f04312b1d0d593d3e709c8f221>
- fcitx-engines.rime <https://gist.github.com/f1ac068d7de50b0d6d2398a9e3c9e33a>
- fcitx5-rime <https://gist.github.com/6f1f3ffcf2ab3358696ea2052cbb23ab>
- ibus-engines.rime <https://gist.github.com/c6817df67f0d0ff22029f4a04636ec54>
- librime <https://gist.github.com/674916cc1fc14c0a211ab3e3827e781b>

  3 packages built successfully:

- fcitx5-chinese-addons
- goldendict
- opencc

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/tools/text/opencc/default.nix:23:3:
```
   |
23 |   enableParallelBuilding = true;
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125606` at be20d1a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- brise <https://gist.github.com/5e854012399a7bd689a23a1c40ba9ca8>
- fcitx-engines.rime <https://gist.github.com/13d2f8de20c2b62811c8ebd49913fc1e>
- fcitx5-rime <https://gist.github.com/9c5560dcdc1a97b40ccced7d9ec0d620>
- ibus-engines.rime <https://gist.github.com/fe4a62ca79f187dd873394feaadb61e4>
- librime <https://gist.github.com/a60c3721b00f691a8ffb07b58e8f347c>

  3 packages built successfully:

- fcitx5-chinese-addons
- goldendict
- opencc

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/tools/text/opencc/default.nix:23:3:
```
   |
23 |   enableParallelBuilding = true;
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
