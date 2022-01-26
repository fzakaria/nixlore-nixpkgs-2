From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ropper should be a python package, not python application
Date: Wed, 26 Jan 2022 16:29:58 +0000
Message-ID: <156876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156876
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ropper can be used as a CLI tool, but also as a python module. For example gef, a gdb extension does this.

The [ropper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/ropper/default.nix) derivation is buildPythonApplication based which makes this problematic. A good example is [goobook](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/goobook/default.nix) which uses buildPythonModule. For goobook, both `import goobook` from python _and_ `$ goobook`  from your shell works.

I have not invented this principle, it's documented here :-) https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function-topythonapplication-function

### Steps To Reproduce
Steps to reproduce the behavior:

Partial of my configuration.nix:
```
environment.systemPackages = with pkgs; [
  (python39.withPackages(ps: with ps; [
    pip

    ropper
  ]))
];
```

### Expected behavior
I can `import ropper` from a python console _and_ I can run ropper from the cli because it ends up in my PATH.

### Additional context
(FYI, additionally, if you install it like I do using the withPackages clause, the current derivation does not add ropper to your PATH. You have to install it as a separate package like python39Packages.ropper.)

### Notify maintainers
@bennofs
@FRidh
@r-ryantm
@artemist
@marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.0, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.335391.77aa71f66fd, nixos-hardware, nixos-unstable-22.05pre347261.6d8215281b2, nur"`
 - channels(kciredor): `"home-manager-21.11, nixos-hardware, nixos-unstable-22.05pre343944.ff377a78794, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156876
