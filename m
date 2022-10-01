From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: 2.5.0 -> 2.5.1
Date: Sat, 01 Oct 2022 15:57:37 +0000
Message-ID: <193885.c1264404582@nixpkgs.nixlore.dev>
In-Reply-To: <193885@nixpkgs.nixlore.dev>
References: <193885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193885#issuecomment-1264404582
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 193885` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- carla
- zrythm

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

zrythm:

got build log for '/nix/store/sbcxyiq5l7j0w0p6m17abzk009mb9ck0-zrythm-1.0.0-alpha.28.1.3' from 'daemon'
When evaluating attribute ‘zrythm’:
warning: meson-cmake
Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/audio/zrythm/default.nix:74:3:
```
   |
74 |   nativeBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md
warning: build-tools-in-build-inputs
flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/zrythm/default.nix:90:3:
```
   |
90 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `bash`.
Near pkgs/applications/audio/zrythm/default.nix:7:3:
```
  |
7 | , bash
  |   ^
```
