From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk*: use latest ffmpeg
Date: Tue, 18 May 2021 13:54:39 +0000
Message-ID: <123513.c843193052@nixpkgs.nixlore.dev>
In-Reply-To: <123513@nixpkgs.nixlore.dev>
References: <123513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123513#issuecomment-843193052
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123513` at 50cb5bc3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- processing

  4 packages failed to build:

- docear <https://gist.github.com/5e21f033fde36f2219bfcc9af63a1f49>
- jrePlugin <https://gist.github.com/811c911f2e5c969b367388e87e931ddf> (jre8Plugin)
- oraclejdk <https://gist.github.com/f6316599d95648260d3ef7fa333d7f3b> (oraclejdk8)
- oraclejre <https://gist.github.com/4448cbc8eea7d950c317e60820cb9fe1> (oraclejre8)

  2 packages skipped due to time constraints:

- ib-controller
- ib-tws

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
