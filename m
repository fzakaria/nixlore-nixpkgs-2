From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg: black screen on boot with sddm (with xorg 1.20.11)
Date: Sun, 18 Apr 2021 18:35:05 +0000
Message-ID: <119822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119822
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After updating to the latest nixos-unstable SDDM no longer shows the login screen, and instead only a black screen with a single underscore `_`. When I try to login via tty (F1-4), it immediately returns authentication failed after entering my username (3 times) so I can't enter my password to try to manually start the X serer/see what's wrong.

This is due to c7fba6a4726c2e81abac9867bb7368b9c28a1f20, bumping xorg from 1.20.10 -> 1.20.11

Here's my journalctl log: https://paste.sr.ht/~mjlbach/682ccf18bfe4c7704cf49e508b86ab393844c7e8

**To Reproduce**
Steps to reproduce the behavior:
My system configuration (and flake) is here https://github.com/mjlbach/nix-dotfiles/blob/master/nixos/configuration.nix

I've tried changing the kernel version (Tried 5_11, 5_10, and 5_9), as well as removing any custom overrides to the X server settings (like disabling flipping).

Disabling `hardware.opengl.setLdLibraryPath = true` shows SDDM again, but it hangs on login.

**Expected behavior**
SDDM returns the login screen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@NixOS/qt-kde 

**Metadata**
https://github.com/mjlbach/nix-dotfiles/blob/master/nixos/flake.lock (I'm using nixos-unstable though locally)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119822
