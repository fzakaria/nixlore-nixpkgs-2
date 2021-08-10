From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio, libcef: support aarch64
Date: Tue, 10 Aug 2021 23:00:36 +0000
Message-ID: <133428.c896366813@nixpkgs.nixlore.dev>
In-Reply-To: <133428@nixpkgs.nixlore.dev>
References: <133428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133428#issuecomment-896366813
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133428` at d158a01e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- obs-studio-plugins.obs-ndi <https://gist.github.com/87c804b74c24918ac3826590004225bb>

  8 packages built successfully:

- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/obs-studio/default.nix:74:3:
```
   |
74 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/obs-studio/default.nix:143:5:
```
    |
143 |     license = licenses.gpl2;
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/obs-studio/default.nix:74:3:
```
   |
74 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133428` at cee1de09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-ndi

  2 packages built successfully:

- libcef
- obs-studio

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libcef/default.nix:95:3:
```
   |
95 |   installPhase = ''
   |   ^
```
