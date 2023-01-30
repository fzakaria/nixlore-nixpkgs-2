From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling linuxPackage_5_4 for armv7l with baseConfig omap2plus_defconfig fails with objcopy: Unable to recognize the format of the input file 'scripts/mod/empty.o'
Date: Mon, 30 Jan 2023 21:44:45 +0000
Message-ID: <213656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213656
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build the following with `nix build .#nixosConfigurations.cross-compiled.config.system.build.kernel`
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-22.11";

  outputs = { self, nixpkgs }@inputs: {

    nixosConfigurations = {
      cross-compiled = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ({pkgs, config, lib, ...}: {

            boot.loader = {
              grub.enable = false;
            };

            boot.kernelPackages = pkgs.linuxPackages_5_4;

            nixpkgs.crossSystem = lib.systems.examples.armv7l-hf-multiplatform // {
              linux-kernel = {
                name = "does-not-compile";
                baseConfig = "omap2plus_defconfig"; # Change this to a non omap config and the build succeeds.
                target = "zImage";
                autoModules = false;
                preferBuiltin = true;
              };
            };

            fileSystems."/" = {
              device = "/dev/sda0";
              fsType = "ext4";
            };

            system.stateVersion = "22.11";
          })
        ];
      };
    };
  };
}

```
### Build log
```
linux-armv7l-unknown-linux-gnueabihf>   SYSTBL  arch/arm/include/generated/calls-eabi.S
linux-armv7l-unknown-linux-gnueabihf>   CC      scripts/mod/empty.o
linux-armv7l-unknown-linux-gnueabihf> objcopy: Unable to recognise the format of the input file `scripts/mod/empty.o'
linux-armv7l-unknown-linux-gnueabihf> make[2]: *** [../scripts/Makefile.build:262: scripts/mod/empty.o] Error 1
linux-armv7l-unknown-linux-gnueabihf> make[1]: *** [/build/linux-5.4.230/Makefile:1139: prepare0] Error 2
linux-armv7l-unknown-linux-gnueabihf> make[1]: Leaving directory '/build/linux-5.4.230/build'
linux-armv7l-unknown-linux-gnueabihf> make: *** [Makefile:179: sub-make] Error 2
error: builder for '/nix/store/as968r14kg7dda9k3lbw6y7daj9bipvb-linux-armv7l-unknown-linux-gnueabihf-5.4.230.drv' failed with exit code 2;
       last 10 log lines:
       >   SYSNR   arch/arm/include/generated/asm/unistd-nr.h
       >   GEN     arch/arm/include/generated/asm/mach-types.h
       >   SYSTBL  arch/arm/include/generated/calls-oabi.S
       >   SYSTBL  arch/arm/include/generated/calls-eabi.S
       >   CC      scripts/mod/empty.o
       > objcopy: Unable to recognise the format of the input file `scripts/mod/empty.o'
       > make[2]: *** [../scripts/Makefile.build:262: scripts/mod/empty.o] Error 1
       > make[1]: *** [/build/linux-5.4.230/Makefile:1139: prepare0] Error 2
       > make[1]: Leaving directory '/build/linux-5.4.230/build'
       > make: *** [Makefile:179: sub-make] Error 2
       For full logs, run 'nix log /nix/store/as968r14kg7dda9k3lbw6y7daj9bipvb-linux-armv7l-unknown-linux-gnueabihf-5.4.230.drv'.

```
### Additional context
If I use one of the non omap default configurations it builds fine. The problem seems to be specific to nix and the `omap2plus_defconfig` for the 5.4 kernel.

### Notify maintainers

@TredwellGit
@Ma27
@NeQuissimus
@qyliss

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 23.05 (Stoat), 23.05.20230123.1b1f506`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.1`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213656
