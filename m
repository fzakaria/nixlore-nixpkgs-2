From: "Nervengift" <Nervengift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher: ulauncher-toggle shebang broken
Date: Sun, 05 Sep 2021 12:10:20 +0000
Message-ID: <136784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136784
X-GitHub-Login: Nervengift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the ulauncher-toggle script fails with
```
/run/current-system/sw/bin/ulauncher-toggle: /nix/store/gzmwv093622ilx03l1q2dkhj07b2jzma-ulauncher-5.9.0/bin/.ulauncher-toggle-wrapped: /usr/bin/sh: bad interpreter: No such file or directory
```
The script just seems to be missing the fix shebang step.

ulauncher is installed globally.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run ulauncher-toggle

### Expected behavior
The script should run.

### Notify maintainers

@aaronjanse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1268.21b696caf39 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1268.21b696caf39"`
 - channels(clemens): `"nixos-20.09.3732.91b77fe6942, unstable-21.05pre279456.04a2b269d89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136784
