From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 106.0b5 -> 106.0b7
Date: Sat, 01 Oct 2022 15:51:53 +0000
Message-ID: <193909.c1264403491@nixpkgs.nixlore.dev>
In-Reply-To: <193909@nixpkgs.nixlore.dev>
References: <193909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193909#issuecomment-1264403491
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 193909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- firefox-devedition-bin
- firefox-devedition-bin-unwrapped

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

firefox-devedition-bin:

got build log for '/nix/store/ycvsncfp4wilvsm2js10dcrkgx76rxbd-firefox-devedition-bin-106.0b6' from 'daemon'
When evaluating attribute ‘firefox-devedition-bin’:
warning: unused-argument
Unused argument: `fetchurl`.
Near pkgs/applications/networking/browsers/firefox/wrapper.nix:2:3:
```
  |
2 | , fetchurl, zip, unzip, jq, xdg-utils, writeText
  |   ^
```
warning: unused-argument
Unused argument: `zip`.
Near pkgs/applications/networking/browsers/firefox/wrapper.nix:2:13:
```
  |
2 | , fetchurl, zip, unzip, jq, xdg-utils, writeText
  |             ^
```
warning: unused-argument
Unused argument: `unzip`.
Near pkgs/applications/networking/browsers/firefox/wrapper.nix:2:18:
```
  |
2 | , fetchurl, zip, unzip, jq, xdg-utils, writeText
  |                  ^
```
firefox-devedition-bin-unwrapped:

got build log for '/nix/store/8z3r3mhai0wc30rz3w777cvhzxghkaja-firefox-devedition-bin-unwrapped-106.0b6' from 'daemon'
When evaluating attribute ‘firefox-devedition-bin-unwrapped’:
warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:154:3:
```
    |
154 |   patchPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
warning: build-tools-in-build-inputs
wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:147:3:
```
    |
147 |   buildInputs = [ wrapGAppsHook gtk3 adwaita-icon-theme ];
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
