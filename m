From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ircdHybrid fails to build with `services.ircdHybrid.enable` set to true
Date: Sat, 05 Aug 2023 06:34:58 +0000
Message-ID: <247284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247284
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On attempting to build the ircdHybrid NixOS module, I get the following error:
```
# nixos-rebuild switch
building Nix...
building the system configuration...
error: A definition for option `systemd.services.ircd-hybrid.after."[definition 1-entry 1]"' is not of type `string matching the pattern [a-zA-Z0-9@%:_.\-]+[.](service|socket|device|mount|automount|swap|target|path|timer|scope|slice)'. Definition values:
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/networking/ircd-hybrid/default.nix': "started networking"
(use '--show-trace' to show detailed location information)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.ircdHybrid.enable = true;` to configuration.nix
2. `nixos-rebuild switch`

### Expected behavior
I expected ircd-hybrid to be automatically configured using my specified settings.

### Metadata
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05.2507.ad73028def6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247284
