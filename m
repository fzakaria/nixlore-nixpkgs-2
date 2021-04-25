From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package for numworks epsilon
Date: Sun, 25 Apr 2021 16:49:20 +0000
Message-ID: <120613.c826353923@nixpkgs.nixlore.dev>
In-Reply-To: <120613@nixpkgs.nixlore.dev>
References: <120613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120613#issuecomment-826353923
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120613` at 49451a7a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- numworks-epsilon

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/science/math/numworks-epsilon/default.nix:36:3:
```
   |
36 |   buildPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/math/numworks-epsilon/default.nix:24:3:
```
   |
24 |   buildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/applications/science/math/numworks-epsilon/default.nix:3:3:
```
  |
3 | , coreutils
  |   ^
```
--------

Result of `nixpkgs-review pr 120613` at 4cfe9f84 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- numworks-epsilon <https://gist.github.com/a218e4ab6008c2fb08db6bd16b2383e3>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
