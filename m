From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils not on scope at install-grub.pl
Date: Mon, 03 Jul 2023 22:09:40 +0000
Message-ID: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Following bug occurs in install-grub.pl when executing the following command
```
$ sudo --preserve-env=PATH,NIX_PATH `which nixos-install` --root /mnt --flake /mnt/etc/nixos#homestation
```
Coreutils functions are not in scope (finishes install when executing in `nix develop nixpkgs#coreutils` but result doesn't boot).

### Steps To Reproduce
Steps to reproduce the behavior:
1. run my [script](https://github.com/Mikilio/dotfiles/blob/main/prepare-nixos.sh) and choose an empty drive on your system
2.  run
```
 sudo git clone https://github.com/Mikilio/dotfiles.git /mnt/etc/nixos
```
4. run
```
$ sudo --preserve-env=PATH,NIX_PATH `which nixos-install` --root /mnt --flake /mnt/etc/nixos#homestation
```
### Expected behavior
It should just finish installation and new disk should be able to boot.

### Examples
Output:
```console
installing the boot loader...
setting up /etc...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
updating GRUB 2 menu...
/nix/var/nix/profiles/system/sw/bin/bash: line 10: rmdir: command not found

```
### Additional context
Installing from Non-NixOS system (Fedora)
The exact commit of my config when this bug occured is [4b14be37e623395232eee63504ca42050385135a](https://github.com/Mikilio/dotfiles/tree/4b14be37e623395232eee63504ca4205038)

### Notify maintainers

@xaverdh
@rnhmjoj

### Metadata
```console
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:25:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241356
