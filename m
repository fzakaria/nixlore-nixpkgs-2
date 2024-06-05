From: "RafTeog" <RafTeog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Wed, 05 Jun 2024 19:55:38 +0000
Message-ID: <249388.c2150845069@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-2150845069
X-GitHub-Login: RafTeog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm encountering a very similar problem that is almost certainly caused by a recent update to NixOS 23.11's channel, possibly in AMD microcode, but we'll see if anyone has other ideas.
>
> Hardware info: GEEKOM A7 (AMD Ryzen 9 7940HS w/ Radeon 780M)
>
> Relevant configuration:
>
> ```nix
> { config, lib, modulesPath, ... }:
> 
> {
>   imports =
>     [ (modulesPath + "/installer/scan/not-detected.nix")
>     ];
> 
>   boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "thunderbolt" "usb_storage" "usbhid" "sd_mod" "sdhci_pci" ];
>   boot.initrd.kernelModules = [ ];
>   boot.kernelModules = [ "kvm-amd" "amdgpu"];
>   boot.extraModulePackages = [ ];
> 
>   hardware.enableRedistributableFirmware = true;
> 
>   networking.useDHCP = lib.mkDefault true;
> 
>   nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
>   hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
> 
>   # Use the systemd-boot EFI boot loader.
>   boot.loader.systemd-boot.enable = true;
>   boot.loader.efi.canTouchEfiVariables = true;
>   boot.kernelParams = ["apm=power_off" "acpi=force" "reboot=acpi"];
> 
> }
> ```
>
> It just started happening within the last week. I also tried using a bootable flashdrive that I created a few months ago from an earlier generation of my nix config and the issue was not there, so it's almost certainly a package/software problem.

I have exactly the same problem, at exactly the time frame mentioned. Running all amd hardware here. This was the config that was working <https://github.com/RafTeog/nixos-sway-basic>. The last commit was on the day that the problem started happening. And only sway stuff was changed, nothing on config or hard-config. I will try the solution kindly mentioned by @chiefnoah.

Thank you!
