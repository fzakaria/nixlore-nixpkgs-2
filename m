From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lapce segfaults when opening a file or folder
Date: Fri, 16 Sep 2022 21:46:22 +0000
Message-ID: <191563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191563
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lapce launches *fine* on NixOS after `nix shell nixpkgs#lapce`. But if I attempt to use the "Open file" or "Open folder" commands in any way, it errors then segfaults with
```
(lapce:464846): GLib-GIO-ERROR **: 00:31:47.576: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  lapce
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#lapce`
2. `lapce`
3. click anywhere on any "Open folder" or "Open file" command.

### Expected behavior
It would've probably opened a file picker for me to choose a folder or file from.

### Notify maintainers
@Eliot00 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[mon@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(mon): `""`
 - nixpkgs: `/etc/nix/flake-channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191563
