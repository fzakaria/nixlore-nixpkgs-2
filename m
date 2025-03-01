From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 05:37:10 +0000
Message-ID: <95901.rc1976310525@nixpkgs.nixlore.dev>
In-Reply-To: <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev> <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#discussion_r1976310525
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

The correctness of this is highly suspect. BLS doesn't specify how to interpret files in the tree that are symlinks to an absolute path like this. What root should be the root for resolving those symlinks? Obviously, in the case of running `bootctl list` or `systemctl kexec` on the booted NixOS system, this happens to use the system's root FS as the root. But that isn't a given in the BLS and doesn't really make sense for an arbitrary BLS boot loader.

Additionally, why must this not be an EFI setup to take this code path? You can still do `copyKernels = false;` on an EFI system, if `$bootPath` is on the root fs and `efiSysMountPoint` is something else.
