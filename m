From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Fri, 11 Jun 2021 07:17:01 +0000
Message-ID: <125451.rc649747306@nixpkgs.nixlore.dev>
In-Reply-To: <125451.rc649739042@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.rc649739042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r649747306
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
> @@ -44,12 +44,12 @@ in
> [...]
> -      "virtio_net" "virtio_pci" "virtio_blk" "virtio_scsi" "virtio_balloon" "virtio_console"
> +      "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "virtio_balloon" "virtio_console"
>  
>        # VMware support.
>        "mptspi" "vmxnet3" "vsock"
>      ] ++ lib.optional platform.isx86 "vmw_balloon"
> -    ++ lib.optionals (!platform.isAarch64 && !platform.isAarch32) [ # not sure where else they're missing
> +    ++ lib.optionals (!platform.isAarch64 && !platform.isAarch32 && !platform.isRiscV) [ # not sure where else they're missing

Good call. Updated the commit.
