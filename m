From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: devilutionx 1.4.0 - build failure - SDL2main
Date: Mon, 07 Nov 2022 12:55:49 +0000
Message-ID: <200022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200022
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of [ZHF for NixOS 22.11](https://github.com/NixOS/nixpkgs/issues/199919), I found that [devilutionx](https://github.com/diasurgical/devilutionX) no longer builds correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *devilutionx*

### Build log
[The first time](https://hydra.nixos.org/build/194823671) it started to fail on hydra, and here's the latest [failure](https://hydra.nixos.org/build/197444853). I can reproduce it locally.

I think that this is the important part, where `SDL2::SDL2main` was not found:

```
...
-- Found Gettext: /nix/store/yzhdxmwvrcgc7i5kizfy45490169gzn5-gettext-0.21/bin/msgmerge (found version "0.21") 
-- Configuring done
CMake Error at CMakeLists.txt:243 (target_link_libraries):
  Target "devilutionx" links to:

    SDL2::SDL2main

  but the target was not found.  Possible reasons include:
    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

CMake Error at CMake/Dependencies.cmake:73 (target_link_libraries):
  The link interface of target "DevilutionX::SDL" contains:

    SDL2::SDL2main

  but the target was not found.  Possible reasons include:
    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  CMakeLists.txt:203 (include)
```

### Notify maintainers

I'm the maintainer, but I'm not sure how to fix it...

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5, NixOS, 22.11 (Raccoon), 22.11pre422009.fdebb81f45a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(karol): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200022
