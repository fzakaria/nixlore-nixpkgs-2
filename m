From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Fri, 24 Dec 2021 09:32:15 +0000
Message-ID: <151019.rc774949304@nixpkgs.nixlore.dev>
In-Reply-To: <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev> <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#discussion_r774949304
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
> @@ -36,31 +30,39 @@ in
> [...]
> -
> -    boot.kernelPackages =
> -      pkgs.recurseIntoAttrs (pkgs.linuxPackagesFor kernel);
> +    boot.extraModulePackages = [ package.kmod ];
>  
> -    boot.blacklistedKernelModules = [ "radeon" ];
> +    boot.kernelPackages = pkgs.linuxKernel.packagesFor
> +      (pkgs.linuxKernel.kernels.linux_5_10.override {

Is 5.10 the only compatible kernel? If so, please make meta.broken a reflection of that fact.
