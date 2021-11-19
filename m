From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: automatically enable microcode updates
Date: Fri, 19 Nov 2021 08:59:48 +0000
Message-ID: <146179.rc752984765@nixpkgs.nixlore.dev>
In-Reply-To: <146179.rc750209097@nixpkgs.nixlore.dev>
References: <146179@nixpkgs.nixlore.dev> <146179.rc750209097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146179#discussion_r752984765
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -111,6 +116,9 @@ sub hasCPUFeature {
>  push @kernelModules, "kvm-intel" if hasCPUFeature "vmx";
>  push @kernelModules, "kvm-amd" if hasCPUFeature "svm";
>  
> +push @attrs, "hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;" if cpuManufacturer "AuthenticAMD";
> +push @attrs, "hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;" if cpuManufacturer "GenuineIntel";

I guess we can go with this option than. We might be also able to remove `amd` and `intel` profiles in many hardware profiles from nixos-hardware.
