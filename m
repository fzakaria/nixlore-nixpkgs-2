From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Mon, 22 Aug 2022 14:27:15 +0000
Message-ID: <187588.c1222439969@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#issuecomment-1222439969
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I managed to test this change with this configuration:

```nix
{ pkgs, lib, ... }:

{
  fileSystems."/".label = "root";
  boot.loader.grub.enable = false;

  hardware.opengl.enable = true;
  hardware.opengl.driSupport = true;
  hardware.opengl.driSupport32Bit = true;

  boot.kernelPackages = pkgs.linuxPackagesFor
    (pkgs.linuxKernel.manualConfig
      { inherit (pkgs) stdenv lib;
        inherit (pkgs.linuxPackages_latest.kernel) src version;
        configfile = /home/rnhmjoj/config;
        allowImportFromDerivation = true;
      });
}
```
It works in the sense that you get the error if `IA32_EMULATION` is off and no error otherwise.
However there are several catches:

1. `requiredKernelConfig` ignores any assertion if the kernel has the `features` attribute:
    ```
    # nixpkgs kernels are assumed to have all required features
    assertions = if config.boot.kernelPackages.kernel ? features then [] else ...
    ```

    So, if you do something like this:
    ```
      hardware.opengl.driSupport32Bit = true;
      boot.kernelPatches = lib.singleton
        { name = "no-32bit-emulation";
          patch = null;
          extraConfig = "IA32_EMULATION n";
        };
    ```
    you wont get the error.

2. `requiredKernelConfig` works by inspecting the attribute `kernel.config`, which
    is only generated if you set `allowImportFromDerivation = true`. If you don't
    do this you won't get error.

3. The error is pretty terrible compared to the current one: 

   ```
   Failed assertions:
   - CONFIG_IA32_EMULATION is not yes!
   ``` 

   There's currently no way to provide a message to explain what is the source
   of the error and why that is a problem.
   We could avoid this by manually writing the assertion (using `kernel.config.isYes`),
   but I'd rather fix this in general. An easy way would be to define a new function
   (name to be defined) like
   ```
   requiredKernelConfig = [
      (config.lib.kernelConfig.isYesForReason
        { option = "IA32_EMULATION"; 
          reason = "Option hardware.opengl.driSupport32Bit requires a kernel that supports 32bit emulation";
        })
   ];
   ```
