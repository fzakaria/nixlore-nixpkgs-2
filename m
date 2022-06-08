From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish completions broken in NixOS 22.05
Date: Wed, 08 Jun 2022 07:08:24 +0000
Message-ID: <176848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176848
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable vendor fish completions provided by Nixpkgs by adding `programs.fish.enable = true;` to configuration.nix (nixos-22.05)
(see also https://nixos.wiki/wiki/Fish)
2. Run `nixos-rebuild switch`

### Build log
```
building Nix...
building the system configuration...
error: value is a string with context while a set was expected

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/fish.nix:262:16:

          261|           generateCompletions = package: pkgs.runCommand
          262|             "${package.name}_fish-completions"
             |                ^
          263|             (
(use '--show-trace' to show detailed location information)
```

### Notify maintainers
@hyperfekt 

### Additional context
Additional fish-configurations:
* `users.defaultUserShell = pkgs.fish`

### Metadata
```console
[user@system:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.118, NixOS, 22.05 (Quokka), 22.05.590.f05e7d39a48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - channels(mrcjk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176848
