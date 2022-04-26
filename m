From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling services.hardware.xow breaks
Date: Tue, 26 Apr 2022 04:21:20 +0000
Message-ID: <170373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170373
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Enabling services.hardware.`xow` (as a systemd service) breaks.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.hardware.xow.enable = true;`
2. `sudo nixos-rebuild switch --upgrade`
3. An error about `git: command not found` and several other errors like "has not been declared", "does not name a type", etc.

### Expected behavior

To rebuild xow and everything else without any issues.

### Notify maintainers

@jansol

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05pre372388.87d34a6b898`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(chris): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170373
