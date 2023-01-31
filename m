From: "mnlnms" <mnlnms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 31 Jan 2023 13:59:47 +0000
Message-ID: <207552.c1410406174@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1410406174
X-GitHub-Login: mnlnms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case someone (with flakes) wants bleeding-edge mesa (from git), with llvm15+mesa from staging-next, and with a fallback entry:
> 
>     1. add these flakes inputs:
> 
> 
> ```
> staging-next.url = "github:NixOS/nixpkgs/staging-next";
> mesa-git-src = {
>   url = "github:chaotic-aur/mesa-mirror/main";
>   flake = false;
> };
> ```
> 
>     2. forward them through `specialArgs`;
> 
>     3. add this module to your output:
> 
> 
> ```nix
> { pkgs, lib, mesa-git-src, staging-next, ... }:
> let
>   future = staging-next.legacyPackages.${pkgs.system};
> 
>   mesaGitApplier = base: base.mesa.overrideAttrs (fa: {
>     version = "23.0.99";
>     src = mesa-git-src;
>     buildInputs = fa.buildInputs ++ [ base.zstd base.libunwind base.lm_sensors ];
>     mesonFlags = lib.lists.remove "-Dgallium-rusticl=true" fa.mesonFlags; # fails to find "valgrind.h" with 23.0+ codebase
>   });
> 
>   mesa-bleeding = mesaGitApplier future;
>   lib32-mesa-bleeding = mesaGitApplier future.pkgsi686Linux;
> in {
>   # Apply latest mesa in the system
>   hardware.opengl.package = mesa-bleeding.drivers;
>   hardware.opengl.package32 = lib32-mesa-bleeding.drivers;
>   hardware.opengl.extraPackages = [ mesa-bleeding.opencl ];
> 
>   # Creates a second boot entry without latest drivers
>   specialisation.stable-mesa.configuration = {
>     system.nixos.tags = [ "stable-mesa" ];
>     hardware.opengl.package = lib.mkForce pkgs.mesa.drivers;
>     hardware.opengl.package32 = lib.mkForce pkgs.pkgsi686Linux.mesa.drivers;
>   };
> }
> ```

Thanks for this, implemented in my config and is working.



> It may also be a good idea to bump your kernel to `linuxPackages_testing`. I could not get to the desktop at all with 6.1.x, had to update to 6.2-rc5. With that and bleeding edge mesa it has finally been somewhat usable.

seems like GDM isnt working with kernel 6.1.8 and mesa 23 ... anyways i am using hyprland, and if i start it with greetd it is working fine.

how did you change to kernel 6.2-rc5 ?

i've done
```
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linux_testing.override {
    argsOverride = rec {
      src = pkgs.fetchurl {
        url = "https://git.kernel.org/torvalds/t/linux-6.2-rc6.tar.gz";
        hash = "sha256-rEpJYw5O6OHSwNY8LxlCsw0p9+u9BUjTQ8FsB6+fLbc=";
      };
      version = "6.2-rc6";
      modDirVersion = "6.2-rc6";
    };
  });
```
but it isnt building for me ... 
getting 
```
building the system configuration...
error: builder for '/nix/store/pca29a7igrpavi6cxvch6qxmg9wvbsb6-linux-config-6.2-rc6.drv' failed with exit code 255;
       last 10 log lines:
       > GOT: #
       > GOT: make[1]: Leaving directory '/build/linux-6.2-rc6/build'
       > GOT: make: Leaving directory '/build/linux-6.2-rc6'
       > warning: unused option: ANDROID
       > error: unused option: DRM_VMWGFX_FBCON
       > error: unused option: EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER
       > error: unused option: NFSD_V2_ACL
       > error: unused option: RANDOM_TRUST_BOOTLOADER
       > error: unused option: RANDOM_TRUST_CPU
       > error: unused option: SQUASHFS_DECOMP_MULTI_PERCPU
       For full logs, run 'nix log /nix/store/pca29a7igrpavi6cxvch6qxmg9wvbsb6-linux-config-6.2-rc6.drv'.
error: 1 dependencies of derivation '/nix/store/1gs6f2iq6qvp44l7fjqhj304w29m0lx2-linux-6.2-rc6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bm7s535ga5nqvdavnik069cwmr8n0w3i-nixos-system-nixos-23.05.20230130.2caf4ef.drv' failed to build
```

also tried rc2 and rc5

only thing i have found so far, that it could be an issue with AMD processors !?
