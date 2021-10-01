From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.9 doesn't detect libraries installed using withPackages
Date: Fri, 01 Oct 2021 17:20:22 +0000
Message-ID: <140174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140174
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I install python libraries like described on nixos.wiki, so
```
with pkgs;
let
  my-python-packages = python-packages: with python-packages; [
    pandas
    requests
    # other python packages you want
  ]; 
  python-with-my-packages = python3.withPackages my-python-packages;
in ...
```
And when I use python38, it all works fine, and python can see those libraries. However, if I just use python3 (which is python 3.9 by default on unstable), python does not see those libraries and instead just gives an import error
```
>>> import requests
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'requests'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install any python 3.9 libraries with `python3.withPackages` or `python39.withPackages`
2. Launch python 3.9
3. Try to import the installed library

### Expected behavior
Python sees the library and imports it successfully

### Additional context
When I try to install the same library with `nix-shell -p python3Packages.requests`, it all works fine, and python is able to detect it.

### Notify maintainers
@FRidh

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.19, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre319562.c21ba4f7bb4"`
 - channels(flexagoon): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    - python3
    - python39
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140174
