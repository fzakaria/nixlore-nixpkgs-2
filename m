From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tonelib-{gfx,jam,zoom}: fixed runtimeDependencies
Date: Tue, 20 Jul 2021 15:21:26 +0000
Message-ID: <130792.c883480752@nixpkgs.nixlore.dev>
In-Reply-To: <130792@nixpkgs.nixlore.dev>
References: <130792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130792#issuecomment-883480752
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130792` at 0ef0c8b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- tonelib-gfx
- tonelib-jam
- tonelib-zoom

--------

Result of `nixpkgs-review pr 130792` at 0ef0c8b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- tonelib-gfx
- tonelib-jam
- tonelib-zoom

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/tonelib-gfx/default.nix:49:3:
```
   |
49 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/tonelib-gfx/default.nix:27:3:
```
   |
27 |   buildInputs = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/tonelib-jam/default.nix:49:3:
```
   |
49 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/tonelib-zoom/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/tonelib-jam/default.nix:27:3:
```
   |
27 |   buildInputs = [
   |   ^
```
