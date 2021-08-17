From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam/proton: missing icd files for nvidia
Date: Tue, 17 Aug 2021 22:37:40 +0000
Message-ID: <134556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134556
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The vulkan icd files for nvidia are missing in steam and causes Black Ops III to not be able to launch properly

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `steam-run ls /usr/share/vulkan/icd.d/`

on my machine I get:
```console
[babbaj@nixos:~]$ steam-run ls /usr/share/vulkan/icd.d/
intel_icd.i686.json    lvp_icd.i686.json    radeon_icd.i686.json
intel_icd.x86_64.json  lvp_icd.x86_64.json  radeon_icd.x86_64.json
```
### Expected behavior
`nvidia_icd32.json` and `nvidia_icd.json` should be present

### Additional context
Running nvidia driver 470.57.02 on a gtx 970, running the nixos-unstable branch and I do not have an intel or amd gpu
@starcraft66 has a similar but working setup with a 1080 ti

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre309163.23485f23ff8, home-manager-21.05, master, nixos-stable-20.09, nixos-unstable-21.11pre309163.23485f23ff8"`
 - channels(babbaj): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134556
