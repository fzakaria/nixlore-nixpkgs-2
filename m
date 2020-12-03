From: "AJChapman" <AJChapman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox-modules is marked as broken
Date: Thu, 03 Dec 2020 05:48:00 +0000
Message-ID: <105762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105762
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NixOS 20.09 fails to build when configured as a VirtualBox host. The error message is:
```
Package ‘virtualbox-modules-6.1.16-5.9.11’ in /nix/store/n1l85sxys8yqackp207pj6ra7vmsrga9-nixos-20.09.2122.2fbcd0b9df9/nixos/pkgs/os-specific/linux/virtualbox/default.nix:20 is marked as broken, refusing to evaluate.
```
**To Reproduce**
Using the latest 20.09, add these lines to configuration.nix:
```
  virtualisation.virtualbox.host = {
      enable = true;
      enableExtensionPack = true;
  };
  users.extraGroups.vboxusers.members = [ "my-username" ];
```
Then run `sudo nixos-rebuild switch`.

**Expected behavior**
The rebuild should succeed, installing VirtualBox.

**Additional context**
This was working before I upgraded to 20.09. I can't track down where the package is marked as broken. It isn't in pkgs/os-specific/linux/virtualbox/default.nix, or in pkgs/applications/virtualization/virtualbox/. Once I set `allowBroken = true;` it compiles and runs fine, so it doesn't really seem to be broken.

**Notify maintainers**

@svanderburg, @ma27, @flokli, @domenkozar.

**Metadata**
```
λ ~/ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.11, NixOS, 20.09.2101.2335e7354f8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2122.2fbcd0b9df9, nixos-unstable-21.03pre255600.24eb3f87fc6"`
 - channels(my-username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105762
