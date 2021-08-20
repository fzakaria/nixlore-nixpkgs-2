From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Fri, 20 Aug 2021 19:03:49 +0000
Message-ID: <106574.rc693160630@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692447132@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692447132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r693160630
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -33,23 +33,28 @@ in
> [...]
>  
>      boot.extraModulePackages = [
>        config.boot.kernelPackages.ena
>      ];
>      boot.initrd.kernelModules = [ "xen-blkfront" "xen-netfront" ];
>      boot.initrd.availableKernelModules = [ "ixgbevf" "ena" "nvme" ];
> -    boot.kernelParams = mkIf cfg.hvm [ "console=ttyS0" "random.trust_cpu=on" ];
> +    boot.kernelParams = mkIf cfg.hvm [ "console=ttyS0,115200n8" "random.trust_cpu=on" ];

Resolved in #134981.
