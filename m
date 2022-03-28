From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: breitbandmessung build fails due to missing command: autoPatchelfFile
Date: Mon, 28 Mar 2022 14:29:23 +0000
Message-ID: <166086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166086
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `breitbandmessung` fails due to missing command `autoPatchelfFile`:
```
$ sudo nixos-rebuild switch
building the system configuration...
error: builder for '/nix/store/bansdpcfz1p3yzrc2y2n61iklbc71z1h-breitbandmessung-3.1.0.drv' failed with exit code 127;
       last 8 log lines:
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > glibPreInstallPhase
       > installing
       > /nix/store/lkk0hf9h4x85mb4lrsf2sh25qm2i4n18-stdenv-linux/setup: line 1360: autoPatchelfFile: command not found
       For full logs, run 'nix log /nix/store/bansdpcfz1p3yzrc2y2n61iklbc71z1h-breitbandmessung-3.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/gvkryrkd675vr27y7ypdh8y39gd6nsxq-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lmv2zm0nwpk2n28di81kpfqag9rk86cx-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bk9nv989l6c7rbwzrcmfp9aha6691447-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z1y6yszbvwqbxn0j4j5alh20y71031hp-etc.drv' failed to build
error: error: 1 dependencies of derivation '/nix/store/91kzm0fr5kqjpfrfr3k02kgph4qh3x7a-nixos-system-home-pc-22.05.20220323.1d08ea2.drv' failed to build
```

### Steps To Reproduce
Install `breitbandmessung`, e.g. via `nix run "nixpkgs#breitbandmessung"`.

### Expected behavior
App should build, install & run without errors.

### Notify maintainers
@B4dM4n

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka), 22.05.20220323.1d08ea2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - nixpkgs: `/nix/store/hsff9pi1qinxljahr833z0xivr1apx27-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166086
