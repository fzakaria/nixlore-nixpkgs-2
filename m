From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape requires python3.pkgs.packaging for "save as optimized svg"
Date: Wed, 10 Aug 2022 13:21:50 +0000
Message-ID: <185911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185911
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

inkscape requires python3.pkgs.packaging for "save as optimized svg"

### Steps to reproduce

```console
[user@laptop1:~]$ inkscape
inkscape: command not found

[user@laptop1:~]$ python
python: command not found

[user@laptop1:~]$ nix-shell -p inkscape --run inkscape
```

draw something, save as optimized svg

error
`ModuleNotFoundError: No module named 'packaging'`

same error with
`nix-shell -p inkscape python3 --run inkscape`

fixed by
`nix-shell -p inkscape python3.pkgs.packaging --run inkscape`

i have not-yet found a cheap solution for `/etc/nixos/configuration.nix`
(cheap as in: avoid rebuilding inkscape)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11.20220803.12363fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `""`
 - channels(root): `"nixpkgs-unstable-e9545762b032559c27d8ec9141ed63ceca1aa1ac"`
 - nixpkgs: `/nix/store/gk9ag5wlkhwi4qbn56fx77g3v41n2a5g-source`

### Ping

inkscape maintainer @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185911
