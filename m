From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to disable the at-least-one-priviledged-user check
Date: Mon, 03 Jan 2022 01:34:39 +0000
Message-ID: <153288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153288
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is no way to intentionally build a NixOS system with no privileged access when `users.mutableUsers=false`.  Sometimes this is desired.  For example:
  * VM images often have no need for either mutableUsers or admin access.
  * NixOS tests hardly ever need mutableUsers or admin access.

This is a fine check to have in place by default, but it needs an escape hatch.

In fact, #93451 already required this escape hatch, and so it just added itself directly to this check as a special case.  But editing the source of nixos/modules/config/users-groups.nix from user configuration with [the whole-module copy/paste + disabledModules escape hatch](https://nixos.org/manual/nixos/stable/#sec-replace-modules) is unpleasant.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix repl <<< 'with import <nixpkgs> {}; (nixos ({modulesPath, ...}: { imports = [ (modulesPath + "/virtualisation/qemu-vm.nix")]; users.mutableUsers = false; })).toplevel'

error: 
Failed assertions:
- Neither the root account nor any wheel user has a password or SSH authorized key.
You must set one to prevent being locked out of your system.
```
### Expected behavior
```
$ nix repl <<< 'with import <nixpkgs> {}; (nixos ({modulesPath, ...}: { imports = [ (modulesPath + "/virtualisation/qemu-vm.nix")]; users.mutableUsers = false; users.requirePrivilegedUser = false; })).toplevel'

«derivation /nix/store/0123456789abcdefghijklmnopqrstuv-nixos-system-nixos-22.05pre-git.drv»
```
### Additional context
6e767657951788775451859f1c36d4eb0230581c Added this check
#5329 and #7308: Original discussion of this check
#93451 exempted Google OS Login from this check (@edef1c)
#91238 fixed this check for special hashes
#22082 and #95130: Discussion about making this check stronger / more nuanced

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153288
