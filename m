From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.2.0 -> 3.2.1
Date: Thu, 18 Mar 2021 06:48:06 +0000
Message-ID: <116705.c801676334@nixpkgs.nixlore.dev>
In-Reply-To: <116705@nixpkgs.nixlore.dev>
References: <116705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116705#issuecomment-801676334
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116705` at 54e316fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- zoxide

  2 packages built successfully:

- direnv <https://gist.github.com/d55598ef6b032278e43de1d8025e2c18>
- fish <https://gist.github.com/18d7cd00e481df1ebc944a1cf850d6c4>

  4 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- coreutils-8.32

Near pkgs/shells/fish/default.nix:215:5:
```
    |
215 |     checkInputs = [
    |     ^
```
Near pkgs/shells/fish/default.nix:204:5:
```
    |
204 |     propagatedBuildInputs = [
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/shells/fish/default.nix:221:5:
```
    |
221 |     checkPhase = ''
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/shells/fish/default.nix:277:7:
```
    |
277 |       license = licenses.gpl2;
    |       ^
```
- warning: unused-argument

Unused argument: `which`.
Near pkgs/shells/fish/default.nix:6:3:
```
  |
6 | , which
  |   ^
```
--------

Result of `nixpkgs-review pr 116705` at 54e316fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- direnv <https://gist.github.com/a8731a288f2ffc5bf34f71b878a482bd>
- fish <https://gist.github.com/1acaacce05246f7a4f25bf3f0b3f0ff2>
- fishPlugins.fishtape <https://gist.github.com/151483602507a87b714184a93d0c9b7f>
- fishPlugins.fishtape_3 <https://gist.github.com/44d20ce9c53af07af517e63288754774>
- fishPlugins.fzf-fish <https://gist.github.com/26803143995b9eea606d65c6072a18af>
- fishPlugins.pure <https://gist.github.com/91a9631f6e8ec1010b5c437ea95193ba>
- vimPlugins.direnv-vim <https://gist.github.com/bd2de47b540645846cdd028e80c891c8>
- zoxide <https://gist.github.com/5e511be285b9e3af70709bb69f1ab04c>

  4 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- coreutils-8.32

Near pkgs/shells/fish/default.nix:215:5:
```
    |
215 |     checkInputs = [
    |     ^
```
Near pkgs/shells/fish/default.nix:204:5:
```
    |
204 |     propagatedBuildInputs = [
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/shells/fish/default.nix:221:5:
```
    |
221 |     checkPhase = ''
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/shells/fish/default.nix:277:7:
```
    |
277 |       license = licenses.gpl2;
    |       ^
```
- warning: unused-argument

Unused argument: `which`.
Near pkgs/shells/fish/default.nix:6:3:
```
  |
6 | , which
  |   ^
```
