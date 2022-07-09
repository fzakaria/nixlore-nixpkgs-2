From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt `mkDerivation` is slightly broken, redundant and should be deprecated
Date: Sat, 09 Jul 2022 11:00:25 +0000
Message-ID: <180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180841
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

a. The Qt `mkDerivation` function provided by `qt` does not support overlay-style package definitions.
b. The Qt `mkDerivation` function is over-engineered because it only adds `wrapQtAppsHook` to `nativeBuildInputs`. A "hierarchy" of `mkDerivation` functions does not compose.

### Steps To Reproduce

#### a.

1. Start a package definition with `mkDerivation (finalAttrs:` where `mkDerivation` isn't `stdenv.mkDerivation` but the one provided by the qt expressions.
2. Eval error

#### b.

1. Write a Haskell or Python package that uses qt
2. Can't use qt's `mkDerivation` as we need to use a language specific `mkDerivation`.

### Expected behavior

Just call `stdenv.mkDerivation` and add `wrapQtAppsHook`. Many packages already do this anyway (resulting in duplicate hooks; apparently harmless?).
Deprecate `qt` `mkDerivation`.

Alternatively, add support for overlay-style mkDerivation in `mkDerivation`, solving only (a).

### Screenshots

### Additional context

Example
 - https://github.com/NixOS/nixpkgs/pull/180606

### Notify maintainers

@NixOS/qt-kde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180841
