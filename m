From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [21.05] nixos-install-scripts: nixos-install ignores -I nixos-config=
Date: Thu, 29 Jul 2021 16:37:48 +0000
Message-ID: <131975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131975
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While reinstalling my system I discovered a bug where `nixos-install` ignores anything you set behind the `-I nixos-config=` flag.

This is due to a hard-coded [if-condition that only takes the NIXOS_CONFIG variable into consideration](https://github.com/NixOS/nixpkgs/blob/c3141f24f0e01eb9b9c2d99b4436b1d9966de24d/nixos/modules/installer/tools/nixos-install.sh#L131).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Move or remove `/mnt/etc/nixos/configuration.nix`
2. Run `nixos-install -I nixos-config=/path/to/your/configuration.nix`
3. `nixos-install` fails with `configuration file /mnt/etc/nixos/configuration.nix doesn't exist`

### Expected behavior
`nixos-install` installs a NixOS system with `/path/to/your/configuration.nix` as configuration entry point.

### Workaround
- Prepend `NIXOS_CONFIG=/path/to/your/configuration.nix` to the `nixos-install` command

### Notify maintainers

@ju1m @edolstra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52-1-lts, NixOS, 21.05.1790.382039c05a1 (Okapi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixos-21.05.1790.382039c05a1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixos-install-tools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131975
