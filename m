From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 55.0.0 -> 56.0.0
Date: Sat, 24 Apr 2021 13:29:19 +0000
Message-ID: <120522.c826093309@nixpkgs.nixlore.dev>
In-Reply-To: <120522@nixpkgs.nixlore.dev>
References: <120522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120522#issuecomment-826093309
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120522` at 60b30e4e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.convert

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/mkvtoolnix/default.nix:38:3:
```
   |
38 |   installPhase = "drake install -j $NIX_BUILD_CORES";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/video/mkvtoolnix/default.nix:37:3:
```
   |
37 |   buildPhase   = "drake -j $NIX_BUILD_CORES";
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

qt5.wrapQtAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/mkvtoolnix/default.nix:30:3:
```
   |
30 |   buildInputs = [
   |   ^
```
