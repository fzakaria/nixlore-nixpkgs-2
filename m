From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fix help for builtins
Date: Mon, 26 Apr 2021 16:46:07 +0000
Message-ID: <120756.c826989791@nixpkgs.nixlore.dev>
In-Reply-To: <120756@nixpkgs.nixlore.dev>
References: <120756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120756#issuecomment-826989791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120756` at 30a13e7c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- direnv
- fish

--------

Result of `nixpkgs-review pr 120756` at 30a13e7c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- direnv
- fish
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.pure
- vimPlugins.direnv-vim

  4 suggestions:

- warning: unused-argument

Unused argument: `which`.
Near pkgs/shells/fish/default.nix:6:3:
```
  |
6 | , which
  |   ^
```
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
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/shells/fish/default.nix:277:7:
```
    |
277 |       license = licenses.gpl2;
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/shells/fish/default.nix:221:5:
```
    |
221 |     checkPhase = ''
    |     ^
```
