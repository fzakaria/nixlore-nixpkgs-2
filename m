From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 02 Dec 2022 19:15:52 +0000
Message-ID: <203641.rc1038450428@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1038450428
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -111,8 +115,22 @@ let
> [...]
> +          # We have to reuse the system image layout as a backing image format (CoW)
> +          # And we can write on the top of it, this way.
> +          # Otherwise, if we are not using the default filesystem layout, maybe, we want the raw disk
> +          # and we do boot using the system image direct kernels (useBootLoader == false),
> +          # but we want to perform operations in the postDeviceCommands
> +          # to format the raw disk, etc. So we will not depend on the system image layout as a backing image format.
> +          # Also, if we are not using a bootloader, we can use the size parameter as we are not using CoW anymore.
> +          # CoW prevent size to be affected to an image, TODO: is this a bug?

This comment could use some cleanup so that its easier to read.
