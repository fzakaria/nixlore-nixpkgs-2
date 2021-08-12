From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Thu, 12 Aug 2021 03:33:39 +0000
Message-ID: <133542.c897322754@nixpkgs.nixlore.dev>
In-Reply-To: <133542@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#issuecomment-897322754
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133542` at 010aa08a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- kwalletcli
- nixos-install-tools
- passExtensions.pass-tomb
- pinentry-emacs (pinentry-curses)
- pinentry-gnome
- pinentry-gtk2
- pinentry-qt
- python38Packages.trezor_agent
- trezor_agent (python39Packages.trezor_agent)
- tomb

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pinentry/default.nix:48:9:
```
   |
48 |         ./autoconf-ar.patch
   |         ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

sudo is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/tomb/default.nix:16:3:
```
   |
16 |   buildInputs = [ sudo zsh pinentry-curses ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/trezor_agent/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/tomb/default.nix:40:5:
```
   |
40 |     license     = licenses.gpl3;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pinentry/default.nix:50:9:
```
   |
50 |         (fetchpatch {
   |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/tomb/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 133542` at 010aa08a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- nixos-install-tools
- passExtensions.pass-tomb
- pinentry-emacs (pinentry-curses)
- pinentry-gnome
- pinentry-gtk2
- pinentry-qt
- python38Packages.trezor_agent
- trezor_agent (python39Packages.trezor_agent)
- tomb

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/trezor_agent/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
