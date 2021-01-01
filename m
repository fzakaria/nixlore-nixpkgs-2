From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: desktopConfiguration causes gnome+kde install to fail
Date: Fri, 01 Jan 2021 13:21:11 +0000
Message-ID: <108124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108124
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When enabling both KDE and Gnome, the system won't eval.

The reason is https://github.com/NixOS/nixpkgs/commit/99d511124620cad08e1bac2c0ca29ea3222d7f5d, which creates a single clashing `desktopConfiguration`.

**To Reproduce**
```
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
```

**Expected behavior**
Have both KDE and Gnome3 available for running

**Notify maintainers**

@worldofpeace 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.xserver.desktopManager.plasma5
  - services.xserver.desktopManager.gnome3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108124
