From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octoprint fails to build due to recent change in black
Date: Tue, 22 Mar 2022 20:23:17 +0000
Message-ID: <165323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165323
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Due to the update in #157800 which includes https://github.com/psf/black/pull/2791 octoprint fails to build in current unstable release. Octoprint needs a `click` version <8, whereas black now demands a version of >= 8.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A octoprint https://github.com/nixos/nixpkgs/tarball/nixos-unstable`

### Expected behavior
octoprint should build.

### Error message
```
ERROR: Could not find a version that satisfies the requirement click>=8.0.0 (from black) (from versions: none)
ERROR: No matching distribution found for click>=8.0.0
```
### Notify maintainers

@abbradar @gebner @WhittlesJr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.26, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(florian): `"agenix"`
 - channels(root): `"agenix, nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
One could add an additional overwrite for black at this point.
On the other hand, octoprint just released its rc2 which drops python2 support and makes a lot of the overwrites unnecessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165323
