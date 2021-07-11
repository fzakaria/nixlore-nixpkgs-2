From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't override Wayland package via programs.xwayland.package
Date: Sun, 11 Jul 2021 10:03:50 +0000
Message-ID: <129922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129922
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to override the Wayland package used by `programs.xwayland` with `programs.xwayland.package` fails with a conflict error:
```
error: The option `programs.xwayland.package' has conflicting definition values:
- In `/etc/nixos/configuration.nix': <derivation /nix/store/gl52fjlhqywcwm80bvdn015d7c4ixj6v-xwayland-21.1.2.drv>
- In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/xwayland.nix': <derivation /nix/store/467jn5x6995vb7qkb71813i4884ym4dp-xwayland-21.1.1.drv>
```
**To Reproduce**

Ensure you have the following channels set up:
```
nixos https://nixos.org/channels/nixos-21.05
nixos-unstable https://nixos.org/channels/nixos-unstable
```
Add the following to your `configuration.nix`:
```
  unstable = import <nixos-unstable> {};

  programs.xwayland = {
    enable = true;
    package = unstable.xwayland;
  };
```
**Expected behavior**
XWayland v21.1.2 should be installed.

**Additional context**
These are the exact commits I'm on:
```
/nix/store/ncyh4ghvhwjw76d68faqlqr2gwjny4sj-nixos-21.05.1412.cf59fbd5396/nixos
/nix/store/jrqf001qvmb1hargb9wixj5m7jjbm2zp-nixos-unstable-21.11pre301414.45fc7d4a35c/nixos-unstable
```
**Notify maintainers**
@lyodaom

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.47, NixOS, 21.05.1412.cf59fbd5396 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1412.cf59fbd5396, nixos-unstable-21.11pre301414.45fc7d4a35c"`
 - channels(josh): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: programs.xwayland
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129922
