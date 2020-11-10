From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL2::SDL2 CMake target does not include $SDL2_PATH in INTERFACE_INCLUDE_DIRECTORIES
Date: Tue, 10 Nov 2020 21:31:55 +0000
Message-ID: <103346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103346
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`sdl2-config.cmake` defines the `SDL2_INCLUDE_DIRS` CMake path. The `SDL2_PATH` environment variable is included in this, and addons like SDL2_mixer append themselves to this path. However, that same file also defines an `SDL2::SDL2` target, which does *not* include `SDL2_PATH` in its include directories. See https://github.com/TerryCavanagh/VVVVVV/issues/542 for an example of an issue caused by this.

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to build an application relying on SDL2::SDL2 adding SDL2_mixer to the include path, such as https://github.com/TerryCavanagh/VVVVVV.

**Expected behavior**
`SDL2::SDL2`'s `INTERFACE_INCLUDE_DIRECTORIES` should include the `SDL2_PATH` environment variable, just like `SDL2_INCLUDE_DIRS`.

**Screenshots**
N/A

**Additional context**
N/A

**Notify maintainers**
@cpages (SDL2), @MP2E (SDL2_mixer)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 20.09.1683.1ae46bffe4a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1683.1ae46bffe4a, kernel-20.09pre237279.8e2b14aceb1, unstable-20.09pre237279.8e2b14aceb1"`
 - channels(leo60228): `"unstable-21.03pre243690.441a7da8080"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: SDL2 SDL2_mixer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103346
