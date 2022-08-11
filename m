From: "portothree" <portothree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `clight` nixos module fails when `location.latitude` is not set with unclear error message
Date: Thu, 11 Aug 2022 10:37:04 +0000
Message-ID: <186079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186079
X-GitHub-Login: portothree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Enabling `clight` nixos service without having `location.latitude` or `location.longitude` fails with `error: The option `location.latitude' is used but not defined.` which is not clear that it's referring to a nixos option and not related to the module.

I can see we have the following assertion in the module that might have a bug:
```nix
    assertions = let
      inRange = v: l: r: v >= l && v <= r;
    in [
      { assertion = config.location.provider == "manual" ->
          inRange config.location.latitude (-90) 90 && inRange config.location.longitude (-180) 180;
        message = "You must specify a valid latitude and longitude if manually providing location"; }
    ];
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `clight` service in a nixos machine without `location` set
2. Run `nixos-rebuild switch`

### Expected behavior
A clear error message pointing to [modules/config/locale.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/config/locale.nix) so it's clear that it depends on another nixos configuration value.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.05 (Quokka), 22.05.20220809.490f617`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186079
