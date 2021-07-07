From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.3.0 -> 3.3.1
Date: Wed, 07 Jul 2021 01:12:49 +0000
Message-ID: <129489.c875192464@nixpkgs.nixlore.dev>
In-Reply-To: <129489@nixpkgs.nixlore.dev>
References: <129489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129489#issuecomment-875192464
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129489` at 3ec3dc0c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- direnv
- fish

--------

Result of `nixpkgs-review pr 129489` at 3ec3dc0c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- direnv
- fish
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- vimPlugins.direnv-vim

  4 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- coreutils-8.32

Near pkgs/shells/fish/default.nix:216:5:
```
    |
216 |     checkInputs = [
    |     ^
```
Near pkgs/shells/fish/default.nix:206:5:
```
    |
206 |     propagatedBuildInputs = [
    |     ^
```
- warning: unused-argument

Unused argument: `which`.
Near pkgs/shells/fish/default.nix:6:3:
```
  |
6 | , which
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/shells/fish/default.nix:222:5:
```
    |
222 |     checkPhase = ''
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/shells/fish/default.nix:277:7:
```
    |
277 |       license = licenses.gpl2;
    |       ^
```
