From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 09:15:54 +0000
Message-ID: <95901.rc1976371310@nixpkgs.nixlore.dev>
In-Reply-To: <95901.rc1976310525@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev> <95901.rc1976310525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#discussion_r1976371310
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -521,6 +530,58 @@ sub addEntry {
> [...]
> +    if ($grubEfi eq "" && !$copyKernels) {
> +        # workaround for https://github.com/systemd/systemd/issues/35729
> +        make_path("$bootPath/kernels", { mode => 0755 });
> +        symlink($bootspec{kernel}, "$bootPath/kernels/$kernel");
> +        symlink($bootspec{initrd}, "$bootPath/kernels/$initrd");
> +        $copied{"$bootPath/kernels/$kernel"} = 1;
> +        $copied{"$bootPath/kernels/$initrd"} = 1;
> +    }

I understand the reasoning for this. It's still highly suspect, and should probably not be considered proper BLS.

And yes, it does have to do with `copyKernels`. Try it out. I did. If you make an EFI system with `/boot` on the root fs and `efiSysMountPoint = "/efi";` or something similar, this will produce a broken result that does not work. The BLS files will point to files that should be in the boot tree, but are not, because you disabled creating these symlinks in the boot tree for EFI systems.

IMO the feature simply shouldn't work without `copyKernels` enabled, because like I said, these symlinks don't make sense in the context of BLS. The fact that it doesn't work with `copyKernels` disabled on EFI systems is just something else that's wrong.
