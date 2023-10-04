From: "ktaf" <ktaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.locate.enable = true; throws error in rebuild!
Date: Wed, 04 Oct 2023 11:45:26 +0000
Message-ID: <258984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258984
X-GitHub-Login: ktaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After this commit 524181b, while I have services.locate.enable = true; in my configuration.nix, rebuilding NixOS throws errors!

Most searchable one:

error: attribute 'override' missing
environment.systemPackages = [ (cfg.locate.override { dbfile = cfg.output; }) ];

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add services.locate.enable = true; in configuration.nix
2. sudo nixos-rebuild switch --flake .#USER

### Expected behavior
Rebuild pkgs...
### Screenshots
![Screenshot-2023-10-04T14:40:35](https://github.com/NixOS/nixpkgs/assets/16401735/3fd1d70d-434c-459a-b52b-56527338a75f)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20231001.fdd898f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(kourosh): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258984
