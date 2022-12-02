From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 02 Dec 2022 19:15:04 +0000
Message-ID: <203641.rc1038449974@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1038449974
X-GitHub-Login: nikstur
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

This is not really accurate anymore. The Disk Layout note is gone and the image might not contain grub, right?
