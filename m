From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: automatically enable microcode updates
Date: Tue, 16 Nov 2021 12:12:20 +0000
Message-ID: <146179.rc750209097@nixpkgs.nixlore.dev>
In-Reply-To: <146179.patch.f93a7f8b56ad@nixpkgs.nixlore.dev>
References: <146179@nixpkgs.nixlore.dev> <146179.patch.f93a7f8b56ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146179#discussion_r750209097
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

Should we just include a module fo intel and kvm? Than we can add more stuff in the future without users having to regenerate it.
