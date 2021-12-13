From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: latte-dock crashes systematically on start
Date: Mon, 13 Dec 2021 12:15:58 +0000
Message-ID: <150524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150524
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since the 21.11 upgrade, latte-dock always crashes on start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a system with nixos-21.11
2. Run `latte-dock`

### Expected behavior
Latte-dock should work normally.

### Screenshots
```console
[user@system:~]$ latte-dock
KCrash: Attempting to start /nix/store/7y6wi812h7vs6cxinq4j4h7zshs1pwiv-latte-dock-0.10.0/bin/latte-dock
KCrash: Application 'latte-dock' crashing...
[1]    774438 segmentation fault (core dumped)  latte-dock
```
### Additional context
* Tested on two different machines with brand new users and new home directories (to rule out possible issues with existing dot files).
* Issue exists since the 21.11 upgrade.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wnmzij43q35h8vil2apilxzkfnjcdj4p-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150524
