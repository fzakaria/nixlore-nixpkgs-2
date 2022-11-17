From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amazon-image: remove some legacy code, fetch ec2 metadata in stage-2
Date: Thu, 17 Nov 2022 21:14:41 +0000
Message-ID: <201676.rc1025739133@nixpkgs.nixlore.dev>
In-Reply-To: <201676.patch.36ca2b495fc5@nixpkgs.nixlore.dev>
References: <201676@nixpkgs.nixlore.dev> <201676.patch.36ca2b495fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201676#discussion_r1025739133
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -64,20 +53,17 @@ in
>      boot.extraModulePackages = [
>        config.boot.kernelPackages.ena
>      ];
> -    boot.initrd.kernelModules = [ "xen-blkfront" "xen-netfront" ];
> -    boot.initrd.availableKernelModules = [ "ixgbevf" "ena" "nvme" ];

Does dropping `ena` from here affect the assertion on line 29? (`"ENA driver fails to build..."`)
