From: "zackelan" <zackelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build 5.10.64-hardened kernel on 21.05
Date: Thu, 16 Sep 2021 23:15:24 +0000
Message-ID: <138203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138203
X-GitHub-Login: zackelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

attempting to upgrade one of my systems from `21.05.2796.110a2c9ebbf` to `21.05.3208.8dd8bd8be74`, I get the following error:

```
these derivations will be built:                                                                                                        
  /nix/store/rrj7ssmb2vfyp2wx20k8vlzxavchfd6i-linux-config-5.10.64.drv                                                                  
  /nix/store/1di13z2crp4vn01hajasr235648j5dpn-linux-5.10.64.drv                                                                         
  /nix/store/2q8pn4q75c6mn4j4i9wni1i62yh4g75b-firmware.drv                                                                              
  /nix/store/dp526519nb61163mvzklcillkb94a8np-etc-nixos.conf.drv                                                                        
  /nix/store/665j0qbdzwac1iwyb2bgs7sdm08lay8v-etc.drv                                                                                   
  /nix/store/s94chz32yi7h839y56vrlmvci5nd63i3-zfs-kernel-2.0.5-5.10.64.drv                                                              
  /nix/store/lqyaqy9abcqkg3ikhflw35y0576jbj6w-linux-5.10.64-modules.drv                                                                 
  /nix/store/pff3y8bk2ck6g8g11x4qmbxkn8fgr8n8-linux-5.10.64-modules-shrunk.drv                                                          
  /nix/store/ajwg51ggkqp3vmvhaii7mvkhbqfspiar-stage-1-init.sh.drv                                                                       
  /nix/store/pcs3lyfbc0a14q2dcisq945gamvqv59d-kernel-modules.drv                                                                        
  /nix/store/z1xwq4zfrrplfp5jhc91viil1ggynfis-initrd-linux-5.10.64.drv                                                                  
  /nix/store/qpp0mkcp3kdf3c1j5w8g9icp6jgrki7g-nixos-system-salladhor-21.05.3208.8dd8bd8be74.drv                                         
building '/nix/store/rrj7ssmb2vfyp2wx20k8vlzxavchfd6i-linux-config-5.10.64.drv'...                                                      
unpacking sources                                                                                                                       
unpacking source archive /nix/store/86xk1zxifd14a2h6h3xklamqmc25gl64-linux-5.10.64.tar.xz                                               
source root is linux-5.10.64

...

applying patch /nix/store/ad91hp5bv5dj3h7lasxh8dljv5rnmych-linux-hardened-5.10.63-hardened1.patch                                                                                                                                                                                
patching file Documentation/admin-guide/kernel-parameters.txt                                                                                                                                                                                                                    
patching file Documentation/admin-guide/sysctl/kernel.rst                                                                                                                                                                                                                        
patching file Documentation/networking/ip-sysctl.rst                                                                                                                                                                                                                             
patching file Makefile                                                                                                                                                                                                                                                           
Hunk #1 FAILED at 2.                                                                                                                                                                                                                                                             
1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej

...

builder for '/nix/store/rrj7ssmb2vfyp2wx20k8vlzxavchfd6i-linux-config-5.10.64.drv' failed with exit code 1
cannot build derivation '/nix/store/1di13z2crp4vn01hajasr235648j5dpn-linux-5.10.64.drv': 1 dependencies couldn't be built
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `boot.kernelPackages = pkgs.linuxPackages_hardened;` in configuration.nix
2. `nixos-rebuild dry-activate`

not 100% sure if this is also required for the repro, but I'm using ZFS-on-root and that's listed in the dependency chain of the build. I don't have a non-ZFS machine to test this hypothesis on.

### Expected behavior

kernel build should succeed

### Additional context

I suspect the issue lies here:

https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/os-specific/linux/kernel/hardened/patches.json

it's trying to apply the hardened patch for 5.10.63, but the kernel was upgraded to 5.10.64 in https://github.com/NixOS/nixpkgs/commit/e9e40f68739417e8083f618ed3eae01243dd4034

### Notify maintainers

@NeQuissimus previously bumped the patch from 5.10.62 to 5.10.63

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61-hardened1, NixOS, 21.05.2796.110a2c9ebbf (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3208.8dd8bd8be74"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138203
