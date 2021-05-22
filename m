From: "svavs" <svavs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cinnamon: polkit sould be a dependency
Date: Sat, 22 May 2021 20:46:33 +0000
Message-ID: <124062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124062
X-GitHub-Login: svavs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Switching to Cinnamon from a KDE Plasma ISO first install, when moving files and forlders to the trash in Nemo there is an alert "Not authorized to perform operation" and no trash is allowed.

This is due to the polkit authority not available. Solved by installing the `polkit_gnome` package.

**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOS from the KDE iso
2. Switch to Cinnamon, uninstalling all KDE Plasma.
3. Login to Cinnamon
4. Open Nemo and trash a folder
5. An alert will pop up and is not possible to trash files or folders through Nemo

**Expected behavior**
No pop up alert should appear when sending to trash.

**Screenshots**
I have no screenshots, sorry..

**Additional context**
Solved by installing the `polkit_gnome` package. Sould be a dependency when enabling Cinnamon.
Before installing  `polkit_gnome`, was possible to send to trash by running `gio trash` in terminal.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.4025.dc326c78a93 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4025.dc326c78a93"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
/pkgs/desktops/cinnamon
```
@mkg20001

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124062
