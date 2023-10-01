From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot hibernate when using linux_zen
Date: Sun, 01 Oct 2023 20:05:22 +0000
Message-ID: <258466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258466
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When hibernating, my machine will immediately reboot and not resume from its previous state. This is only observed when using `linuxPackages_zen`, not `linuxPackages` or `linuxPackages_latest`

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `boot.kernelPackages` to `pkgs.linuxPackages_zen`
2. hibernate

### Expected behavior
The computer should power down and later resume its previous session.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.05 (Stoat), 23.05.20230930.15c4fb6`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(lunik1): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258466
