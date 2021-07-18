From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: deprecate phases
Date: Sun, 18 Jul 2021 11:36:24 +0000
Message-ID: <130541.c882042997@nixpkgs.nixlore.dev>
In-Reply-To: <130541@nixpkgs.nixlore.dev>
References: <130541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130541#issuecomment-882042997
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130541` at f439e8db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- openvino
- python38Packages.openvino
- python39Packages.openvino

  6 packages built successfully:

- bashup-events32
- bashup-events44
- nix-info-tested
- passExtensions.pass-checkup
- shellcheck
- vscode-extensions.timonwong.shellcheck

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/shellcheck/default.nix:30:5:
```
   |
30 |     buildPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/shellcheck/default.nix:24:41:
```
   |
24 |     inherit (haskellPackages.ShellCheck) meta src;
   |                                         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/shellcheck/default.nix:34:5:
```
   |
34 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 130541` at f439e8db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- bashup-events32
- bashup-events44
- nix-info-tested
- passExtensions.pass-checkup
- shellcheck

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/shellcheck/default.nix:30:5:
```
   |
30 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/shellcheck/default.nix:34:5:
```
   |
34 |     installPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/shellcheck/default.nix:24:41:
```
   |
24 |     inherit (haskellPackages.ShellCheck) meta src;
   |                                         ^
```
