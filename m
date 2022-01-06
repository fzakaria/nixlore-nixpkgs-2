From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildFHSUserEnv` doesn't works with nix-shell shebang `-i` pattern
Date: Thu, 06 Jan 2022 08:19:43 +0000
Message-ID: <153693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153693
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The man page of `nix-shell` described a usage like
```shell
#! /usr/bin/env nix-shell
#! nix-shell deps.nix -i python
```
But this pattern doesn't work when `deps.nix` uses `buildFHSUserEnv`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a file named `script.sh` with following content:
```python
#! /usr/bin/env nix-shell
#! nix-shell deps.nix -i sh
python3 --version
```
2. Create a file named `deps.nix` with following content:
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "devbox";
  targetPkgs = pkgs: (with pkgs; [
    python38
    python38Packages.pip
    python38Packages.virtualenv
    pythonManylinuxPackages.manylinux2014Package
  ]);
  runScript = "bash";
}).env
```
3. Execute `chmod +x ./script.sh && ./script.sh`

### Expected behavior

Execute `./script.sh` prints the correct python version info which is `python3.8` or similar things

### Got

Execute `./script.sh` enters bash without printting anything

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.5-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"n-22.05pre343321.78cd22c1b86, nixos-22.05pre343321.78cd22c1b86, nixpkgs-22.05pre343295.adf7f03d3bf"`
 - channels(lc): `"n-21.11pre325514.a4bf4434570, nixos-21.11pre325514.a4bf4434570"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153693
