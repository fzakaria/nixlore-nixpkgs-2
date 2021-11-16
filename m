From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: automatically enable microcode updates
Date: Tue, 16 Nov 2021 12:34:09 +0000
Message-ID: <146179.rc750225414@nixpkgs.nixlore.dev>
In-Reply-To: <146179.rc750209097@nixpkgs.nixlore.dev>
References: <146179@nixpkgs.nixlore.dev> <146179.rc750209097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146179#discussion_r750225414
X-GitHub-Login: Artturin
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

so move https://github.com/NixOS/nixos-hardware/tree/master/common/cpu to https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/hardware/cpu

the only cpu specific option in those is updateMicrocode

btw most of the intel cpu options should be in gpu/intel instead of cpu/intel
