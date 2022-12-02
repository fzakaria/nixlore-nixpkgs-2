From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 02 Dec 2022 19:40:57 +0000
Message-ID: <203641.rc1038470120@nixpkgs.nixlore.dev>
In-Reply-To: <203641.rc1038449974@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.rc1038449974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1038470120
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -198,103 +212,35 @@ let
>  
>    regInfo = pkgs.closureInfo { rootPaths = config.virtualisation.additionalPaths; };
>  
> -
>    # Generate a hard disk image containing a /boot partition and GRUB
>    # in the MBR.  Used when the `useBootLoader' option is set.
>    # Uses `runInLinuxVM` to create the image in a throwaway VM.
>    # See note [Disk layout with `useBootLoader`].

Right!
