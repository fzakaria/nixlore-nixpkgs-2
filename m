From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] oraclejdk*: use latest ffmpeg
Date: Fri, 11 Jun 2021 11:04:58 +0000
Message-ID: <126582.c859502842@nixpkgs.nixlore.dev>
In-Reply-To: <126582@nixpkgs.nixlore.dev>
References: <126582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126582#issuecomment-859502842
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126582` at de241208 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- processing

  3 packages failed to build:

- docear <https://gist.github.com/50f8524d5412cb16a918ea8c89e89bed>
- jrePlugin <https://gist.github.com/99a55aec70ad4f42d2c9ea97924483c3> (jre8Plugin)
- oraclejre <https://gist.github.com/7195c3799f5398d4b9163c5785ace8d9> (oraclejre8)

  3 packages skipped due to time constraints:

- ib-controller
- ib-tws
- oraclejdk (oraclejdk8)

  3 suggestions:

- warning: unused-argument

Unused argument: `config`.
Near pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:18:3:
```
   |
18 | , config
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:184:3:
```
    |
184 |   meta = with lib; {
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:92:3:
```
   |
92 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126582` at de241208 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- docear <https://gist.github.com/6b8080798742541a10566a97b63f0309>
- javacard-devkit <https://gist.github.com/501bb088b5af5b949f4c748e03655f95>
- jrePlugin <https://gist.github.com/ab9a30fede4f25774106f5abffe905db> (jre8Plugin)
- oraclejre <https://gist.github.com/8020750f9abd2ee60bb5f7f1625086e1> (oraclejre8)

  5 packages skipped due to time constraints:

- ib-controller
- ib-tws
- oraclejdk (oraclejdk8)
- processing
- sqldeveloper

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:184:3:
```
    |
184 |   meta = with lib; {
    |   ^
```
- warning: unused-argument

Unused argument: `config`.
Near pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:18:3:
```
   |
18 | , config
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:92:3:
```
   |
92 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
