From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash mismatch when installing Factorio from Master
Date: Thu, 18 Jun 2020 20:13:28 +0000
Message-ID: <91059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91059
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When installing the "factorio" package, I get a hash mismatch after a suspiciously short download time.

**To Reproduce**
Steps to reproduce the behavior:

Add the following lines to configuration.nix:
```
pkgsUnstable = import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz) { config.allowUnfree = true;};
                            factorio = pkgs.factorio.override {
                                  username = "CENSORED";
                                  token = "CENSORED";
                                  branch = "experimental";
                            };
```
The, add `factorio` to the environment packages and apply `nixos-rebuild build`

**Expected behavior**

Factorio is installed without issues.

**Screenshots**
```
trying https://factorio.com/get-download/0.17.79/alpha/linux64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   317    0   317    0     0    183      0 --:--:--  0:00:01 --:--:--   182
100  9595    0  9595    0     0   3945      0 --:--:--  0:00:02 --:--:--  3945
hash mismatch in fixed-output derivation '/nix/store/gs9khmgs32x2pdd9jgrbm57zigyk930k-factorio_alpha_x64-0.17.79.tar.xz':
  wanted: sha256:1fg2wnia6anzya4m53jf2xqwwspvwskz3awdb3j0v3fzijps94wc
  got:    sha256:1gxvmrs8p9zbwkac538ryxjnyq8h7x73nkxvw2d73ny7r4v7r1cn
```
**Notify maintainers**

@Baughn @elitak @erictapen

**Metadata**
 - host os: `Linux 4.19.116, NixOS, 19.09.2518.8260cd5bc65 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2518.8260cd5bc65"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91059
