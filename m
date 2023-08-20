From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Waydroid module needs ashmem
Date: Sun, 20 Aug 2023 06:05:14 +0000
Message-ID: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to add Waydroid, I got this assertion
```
error:
       Failed assertions:
       - CONFIG_ANDROID_BINDER_IPC is not enabled!
       - CONFIG_ANDROID_BINDERFS is not enabled!
       - CONFIG_ASHMEM is not enabled!
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `virtualisation.waydroid.enable = true;` on NixOs 23.05

### Expected behavior
Config should work

### Additional context
Using [nixos-apple-silicon](https://github.com/tpwrules/nixos-apple-silicon) for Apple M1 Pro support.

### Notify maintainers

@eclairevoyant

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.3.0-asahi, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
*Yes, I know it says 23.11pre-git but I am on NixOS 23.05 in my Flake.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250302
