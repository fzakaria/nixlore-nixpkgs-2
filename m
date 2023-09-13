From: "freopen" <freopen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: raspberrypi-eeprom
Date: Wed, 13 Sep 2023 10:06:56 +0000
Message-ID: <254921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254921
X-GitHub-Login: freopen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. use `${pkgs.raspberrypi-eeprom}/bin/rpi-eeprom-update -a` inside an activation script.

### Build log

```
/nix/store/xwzp2zvwm0mhcnyad58bzmlpw6mhyc2a-raspberrypi-eeprom-2023.01.11-138c0/bin/.rpi-eeprom-update-wrapped: line 288: awk: command not found
grep: write error: Broken pipe
Activation script snippet 'firmware-update' failed (127)
```

### Additional context

Looks like `awk` is not present in wrapper's PATH.

### Notify maintainers

@dasJ 

### Metadata

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.11 (Tapir), 23.11.20230911.3a2786e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.11pre518598.5690c4271f29"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254921
