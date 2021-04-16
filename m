From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5: 5.21.3 -> 5.21.4
Date: Fri, 16 Apr 2021 09:36:54 +0000
Message-ID: <119598.c821052636@nixpkgs.nixlore.dev>
In-Reply-To: <119598@nixpkgs.nixlore.dev>
References: <119598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119598#issuecomment-821052636
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119598` at 2ef27e26 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  227 packages marked as broken and skipped:

- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadi-search
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.alkimia
- libsForQt512.baloo-widgets
- libsForQt512.bluedevil
- libsForQt512.bomber
- libsForQt512.bovo
- ...

  258 packages skipped due to time constraints:

- ajour
- amarok (amarok-kf5)
- calligra
- carla
- colord-kde
- digikam
- fly
- grit
- httpx
- kdev-php
- ...

  2 packages built successfully:

- entt
- nimmm

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/servers/rippled/default.nix:156:3:
```
    |
156 |   checkPhase = ''
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/terminal-emulators/nimmm/default.nix:51:5:
```
   |
51 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/terminal-emulators/nimmm/default.nix:39:3:
```
   |
39 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/terminal-emulators/nimmm/default.nix:44:3:
```
   |
44 |   installPhase = ''
   |   ^
```
