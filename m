From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Thu, 17 Mar 2022 20:12:23 +0000
Message-ID: <164064.c1071350219@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1071350219
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried to revert OVMF back but it doesn't help:
> 
> ```
>   virtualisation = {
> 
>     libvirtd = {
>       qemu.ovmf.package = pkgs.OVMFFull.override {
>         secureBoot = true;
>         csmSupport = true;
>         httpSupport = true;
>         tpmSupport = true;
>         edk2 = pkgs.edk2.overrideAttrs (oldAttrs: rec {
>           version = "202108";
> 
>           src = pkgs.fetchFromGitHub {
>             owner = "tianocore";
>             repo = "edk2";
>             rev = "edk2-stable202108";
>             fetchSubmodules = true;
>             sha256 = "1ps244f7y43afxxw6z95xscy24f9mpp8g0mfn90rd4229f193ba2";
>           };
> 
>           patches = [
>             # Pull upstream fix for gcc-11 build.
>             (pkgs.fetchpatch {
>               name = "gcc-11-vla.patch";
>               url = "https://github.com/google/brotli/commit/0a3944c8c99b8d10cc4325f721b7c273d2b41f7b.patch";
>               sha256 = "10c6ibnxh4f8lrh9i498nywgva32jxy2c1zzvr9mcqgblf9d19pj";
>               # Apply submodule patch to subdirectory: "a/" -> "BaseTools/Source/C/BrotliCompress/brotli/"
>               stripLen = 1;
>               extraPrefix = "BaseTools/Source/C/BrotliCompress/brotli/";
>             })
>           ];
>         });
> 
>       };
> 
>       qemu.swtpm.enable = true;
>     };
> ```

hello
While using flake, I can make it work with nixos-stable input or the following commit

```nix
  inputs = {
    nixos-stable.url = "github:NixOS/nixpkgs/nixos-21.11";
    nixos-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    ## OVMFFull working commit
    #edk2-202108.url = "github:NixOS/nixpkgs/cab0dd3777d0e98ff37fd804fa6f8797331c85fd";
    
};
  outputs = inputs @ {self, ...}: 

    customNixOSModules = import ./NixOS/modules;

    nixosConfigurations = {
      desktop = inputs.nixos-unstable.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs;};
        modules = [
          ./NixOS/hosts/desktop/configuration.nix
          self.customNixOSModules
        ];
      };
};
```

and inside my virt-manager config
```nix
{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
with lib; let
  cfg = config.customNixOSModules.virt;
in {
  options.customNixOSModules.virt = {
    enable = mkOption {
      type = types.bool;
      default = false;
      description = ''
        whether to enable virt globally or not
      '';
    };
  };

  config = mkIf cfg.enable {
    virtualisation = {
      libvirtd = {
        enable = true;
        qemu = {
          ovmf.enable = true;
          swtpm.enable = true;
          #ovmf.package = inputs.edk2-202108.legacyPackages.x86_64-linux.OVMFFull;
          ovmf.package = inputs.nixos-stable.legacyPackages.x86_64-linux.OVMFFull;
        };
      };
    };
```
