From: "tqwewe" <tqwewe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zellij fails when starting in nix shell
Date: Mon, 20 Mar 2023 04:10:01 +0000
Message-ID: <222137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222137
X-GitHub-Login: tqwewe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting a shell with zellij package, I get an error:
```
❯ nix-shell -p zillij
error: undefined variable 'zillij'

       at «string»:1:107:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (zillij) ]; } ""
             |                                                                                                           ^
(use '--show-trace' to show detailed location information)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p zellij`

### Expected behavior
Zellij should be available in a new nix shell.

### Notify maintainers

@therealansh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.96, NixOS, 22.11 (Raccoon), 22.11.20230302.96e1871`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/mh2gsjjpvckd42b205h9g2fjypximf9d-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222137
