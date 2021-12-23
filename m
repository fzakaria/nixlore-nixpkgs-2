From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corrupt files in /var/lib/nixos/ cause NixOS to fail to boot
Date: Thu, 23 Dec 2021 07:39:49 +0000
Message-ID: <151865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151865
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If /var/lib/nixos/uid-map or /var/lib/guid-map (/var/lib/nixos/auto-subuid-map is also likely a problem) somehow become corrupted (invalid json), nixos fails to boot from any generation and causes nixos-install to fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. replace /var/lib/nixos/uid-map with an empty file
2. reboot

### Expected behavior
If the files exist but fails to be parsed nixos should revert to the same behavior as when the files don't exist.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The code responsible is here [https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl](url) at lines 10, 13, and 315
I also have no idea how this happened to me

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[babbaj@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(babbaj): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: users
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151865
