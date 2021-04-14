From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway (1.6) / wlroots (0.13.0) broke screen sharing and gnome3 pinentry popups
Date: Wed, 14 Apr 2021 17:53:28 +0000
Message-ID: <119445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119445
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The recent update of sway and wlroots seems to have broken screen sharing as well as gnome3 pinentry popups.

**To Reproduce**
Steps to reproduce the behavior:

I've built a system on 311ceed827f531f88f46222920cd1ebb2c101f73 (current nixos-unstable, there neither of the mentioned things works).

But if I build a system on 04a2b269d8921505a2969fc9ec25c1f517f2b307 (previous unstable, there both of the mentioned things works.).

I've then checked out 04a2b269d8921505a2969fc9ec25c1f517f2b307 and copied the folders `pkgs/development/libraries/wlroots/` and `pkgs/applications/window-managers/sway/` from master into my checkout and built a system based on the old unstable but with only those two packages updated. Then it's still broken. So it's at least isolated to those two packages.

**Expected behavior**
I expect screen sharing to work.

I also expect to be able to unlock my security key from places where the ncurses interface doesn't work (like within Emacs).

**Additional context**
Here's my complete sway setup: https://github.com/etu/nixconfig/blob/main/modules/my-sway.nix#L465-L516

**Notify maintainers**
cc @primeos @Synthetica9 @Ma27 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.9, NixOS, 21.05.git.04a2b269d89M (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nix/nixos-unstable`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sway wlroots
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119445
