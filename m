From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extraGSettingsOverridePackages does not work for gnome extensions
Date: Sun, 16 May 2021 11:45:22 +0000
Message-ID: <123235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123235
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
services.xserver.desktopManager.gnome.extraGSettingsOverrides cannot be used to override settings for extensions. When you try to add them to extraGSettingsOverridePackages rebuilding will fail as the schemas are in a different location than assumed here https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/desktop-managers/gnome.nix#L33

**To Reproduce**
Steps to reproduce the behavior:
1. Add gnome extensions to services.xserver.desktopManager.gnome.extraGSettingsOverridePackages
2. Attempt to rebuild the system configuration

**Expected behavior**
The gsettings schemas of the extension are picked up and I can use extraGSettingsOverrides to configure the defaults.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.20, NixOS, 21.05.20210513.78632af (Okapi)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-20.03.3191.504f993df9a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- services.xserver.desktopManager.gnome
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123235
