From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PySide2 missing Qt3DCore module
Date: Thu, 15 Sep 2022 10:51:43 +0000
Message-ID: <191313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191313
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The python3 package `pyside2` appears to be missing the `Qt3DCore` submodule.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix-shell -p 'python3.withPackages (ps: with ps; [pyside2])' --run python3`
2. `>>> import PySide2.Qt3DCore`
```console
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'PySide2.Qt3DCore'
```
### Expected behavior
The python `import PySide2.Qt3DCore` statement to succeed.

### Additional Context
https://doc.qt.io/qtforpython-5/PySide2/Qt3DCore/index.html

### Notify maintainers
@gebner

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.05 (Quokka), 22.05.20220831.067d5d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191313
