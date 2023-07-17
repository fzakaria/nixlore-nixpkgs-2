From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux gasket kernel module for google coral tpu devices
Date: Mon, 17 Jul 2023 17:14:27 +0000
Message-ID: <244009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244009
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is a issue when trying to add this ( https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/os-specific/linux/gasket/default.nix#L29 ) to the boot.extraModulePackages list. As noted by clever in irc "all out-of-tree modules should be in packagesFor, which lets you just boot.extraModulePackages = [config.boot.kernelPackages.gasket ];"

### Steps To Reproduce
Steps to reproduce the behavior:
boot.extraModulePackages = [ (pkgs.gasket.override { kernel = config.boot.kernelPackages.kernel; }) ]; is what is needed but  boot.extraModulePackages = [config.boot.kernelPackages.gasket ]; is the expected.

### Expected behavior
boot.extraModulePackages = [config.boot.kernelPackages.gasket ]; in the hardware-configuration.nix

### Additional context
This is needed to get the gasket kernel module added so that /dev/apex_X devices show up under /dev/

### Notify maintainers
@kylehendricks 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244009
