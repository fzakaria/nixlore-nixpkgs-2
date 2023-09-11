From: "heinwol" <heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: super-productivity: white screen after launch
Date: Mon, 11 Sep 2023 12:05:09 +0000
Message-ID: <254546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254546
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launched, it ends up with a white screen, frozen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. launch `super-productivity`

### Additional context
It's really the same as #253887. Probably related to electron update in `nixpkgs-unstable`.

### Fix options
It fixes when [proper](https://github.com/johannesjo/super-productivity/blob/bb0c84b9a9173abf9f423c0b3f21273c24de128d/package.json#L179) electron version (23) is passed as input to derivation of super-productivity. We can either apply this (dirty?) fix or try to upstream electron update. The latter sounds too hard, i would personally go with the first option, though this electron version is deprecated.

### Notify maintainers

@offline -- don't know what that means (probably unmaintained?)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.130, NixOS, 23.11 (Tapir), 23.11.20230904.3c15fee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos, nixos-stable-22.11, nixos-unstable"`
 - channels(heinwol): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254546
