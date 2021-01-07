From: "lukasz-m-maciejewski" <lukasz-m-maciejewski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] Network manager crash in i3gaps
Date: Thu, 07 Jan 2021 00:04:04 +0000
Message-ID: <108624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108624
X-GitHub-Login: lukasz-m-maciejewski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Duplicate of  [#99197](https://github.com/NixOS/nixpkgs/issues/99197), but on the i3gaps fork of the i3 WM.

Any tray app ( Network Manager applet in particular) crashes after an in-place restart of i3 or e.g. after resume from suspend.

**To Reproduce**
Steps to reproduce the behavior:
1.
```
programs.nm-applet.enable = true
services.xserver.windowManager.i3.enable = true;
services.xserver.windowManager.i3.package = pkgs.i3-gaps 
```
2. Log in to the session and restart i3 in place.


**Expected behavior**
Tray applications persist after restart.

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.86, NixOS, 20.09.2497.4a75ca4a4e7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2497.4a75ca4a4e7"`
 - channels(lukaszm): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
@fmthoma 
```yaml
# a list of nixos modules affected by the problem
module: i3-gaps
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108624
