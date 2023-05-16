From: "awall" <awall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sudo nixos-rebuild edit` doesn't use default editor
Date: Tue, 16 May 2023 19:59:35 +0000
Message-ID: <232558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232558
X-GitHub-Login: awall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running `nixos-rebuild edit` as root, the default editor is ignored. It always uses nano, no matter how anything is configured.

### 👟 Reproduction steps

1. Add `programs.neovim.enable = true;` and `programs.neovim.defaultEditor = true;` to `/etc/nixos/configuration.nix`.
2. Run `sudo nixos-rebuild switch`.
3. Reboot the machine.
4. In a prompt, type `sudo nixos-rebuild edit`.
5. **BUG: the file is opened in nano, instead of neovim.**

### 👀 Expected behavior

`sudo nixos-rebuild edit` should open `/etc/nixos/configuration.nix` in neovim.

### 😓 Actual Behavior

`sudo nixos-rebuild edit` opens `configuration.nix` in nano, regardless of my configuration.


**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232558
