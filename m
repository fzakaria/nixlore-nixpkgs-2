From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvisual: fails to build when cross-compiling to aarch64
Date: Sat, 18 Feb 2023 20:47:13 +0000
Message-ID: <217006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217006
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Cross-compiling `libvisual` fails due to being unable to execute `sdl-config`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.libvisual`

### Expected behavior

A working package should get produced.

### Screenshots

N/A

### Additional context

Today `SDL` is in `buildInputs` which would usually make sense, but on the build platform that isn’t pulling in a correct executable `sdl-config`.

### Notify maintainers

N/A

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.93, NixOS, 23.05 (Stoat), 23.05.20230213.f1f9ae6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217006
