From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/emacs: Emacs module installs a desktop file which conflicts with emacs package
Date: Wed, 26 Jul 2023 12:39:18 +0000
Message-ID: <245533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245533
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Emacs module adds both Emacs and a [desktop file](https://github.com/NixOS/nixpkgs/blob/c516ad1ee1c9d64d420a14439f50af51aead01bb/nixos/modules/services/editors/emacs.nix#L18) emacsclient.desktop to systemPackages, however Emacs already comes with its own emacsclient.desktop. 

This file was added for #30396, when Emacs probably didn't have this yet.

> system-path> warning: collision between \`/nix/store/v9h3hlb5bnm8p4wj8g82r22mmmmd0fws-emacsclient.desktop/share/applications/emacsclient.desktop' and \`/nix/store/zbshrqb6f51px21mgba28hrfxri2jgrp-emacs-with-packages-29.0.92/share/applications/emacsclient.desktop'

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set services.emacs.enable = true
2. Build configuration
3. Check sw/share/applications/emacsclient.desktop, it's not the one installed by the NixOS module

### Expected behavior
Currently installing this file is pointless. I'd probably just remove it since the one included in Emacs does pretty much the same thing. Alternatively, rename it to emacseditor.desktop.

### Notify maintainers

@adisbladis

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11.20230725.3e7b27d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245533
