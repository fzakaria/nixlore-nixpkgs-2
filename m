From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken "kernel.features" in linuxManualConfig
Date: Wed, 15 Feb 2023 21:35:51 +0000
Message-ID: <216529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216529
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
if `linuxManualConfig` is used, it's impossible to set features and default ones are broken

### Steps To Reproduce
Steps to reproduce the behavior:
1. use `linuxManualConfig`
```
 cat /etc/nixos/configuration.nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, ... }:


let 
  inherit (pkgs) lib buildEnv; 
  nixpkgsmaster = import <nixpkgsmaster>{};
  nixpkgsunstable = import <nixpkgsunstable>{};
  nixpkgs2111 = import <nixpkgs2111>{};
  nixpkgs2105 = import <nixpkgs2105>{};
  nixpkgs2009 = import <nixpkgs2009>{};
  nixpkgs2003 = import <nixpkgs2003>{};
  nixpkgs1809 = import <nixpkgs1809>{};
  nixgl = import <nixgl>{};
  my_kernel = (nixpkgsmaster.linuxManualConfig rec {
      inherit (pkgs) stdenv;
      version = "6.2-rc8";
      modDirVersion = "6.2.0-rc8";
#      ignoreConfigErrors = true;
      allowImportFromDerivation = true;
      src = pkgs.fetchurl {
        url = "https://git.kernel.org/torvalds/t/linux-${version}.tar.gz";
        hash = "sha256-dH1yngib/jfQwHEzONCcSP4VVoGsxIWUm7ABAmOXpzI=";
      };
      configfile = /home/sss/git/kernel/config_nixos;
      features.ia32Emulation = true;
      #config = {
      #  CONFIG_IA32_EMULATION = "y";
      #   CONFIG_MODULES = "y";
      #   CONFIG_FW_LOADER = "y";
      #};
    });
in {
  imports =
    [ # Include the results of the hardware scan.
    ./hardware-configuration-local.nix
    ./network.nix
    ./guix.nix
    ./alien.nix
  ];
boot.kernelPackages = (nixpkgsmaster.linuxPackagesFor my_kernel);
```
2. use anything that rely on `kernel.features`
```
  hardware.opengl = {                                                                                                                                                                           
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-ocl
    ];
    driSupport = true;
    driSupport32Bit = true;
    extraPackages32 = with pkgs; [
      driversi686Linux.intel-media-driver
    ];
  };
```
3. `nixos-rebuild switch`

### Expected behavior
kernel with custom config should be built with appropriate features set initialized

### Actual result
```
building Nix...
building the system configuration...
error:
       Failed assertions:
       - Option driSupport32Bit requires a kernel that supports 32bit emulation
(use '--show-trace' to show detailed location information)
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-rc8, NixOS, 22.11 (Raccoon), 22.11.2579.75e0a511d0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"alien, android-nixpkgs, nixgl, nixos-22.11-small, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-22.05-small, nixpkgsmaster, nixpkgsunstable, nur"`
 - channels(sss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216529
