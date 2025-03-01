From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 09:02:56 +0000
Message-ID: <95901.rc1976369709@nixpkgs.nixlore.dev>
In-Reply-To: <95901.rc1976310525@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev> <95901.rc1976310525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#discussion_r1976369709
X-GitHub-Login: rnhmjoj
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

This is working around a bug in systemd, of course it's not "correct" according to the BLS spec.
See what I wrote in the issue I linked:

> systemctl kexec expects the paths of the kernel and initrd to be relative to /run/boot-loader-entries/ and fails with File not found. Without an ESP I would expect the path to be absolute (relative to /), given the [updated specification](https://uapi-group.org/specifications/specs/boot_loader_specification/#type-1-boot-loader-entry-keys) even says:

> linux specifies the Linux kernel image to execute. The value is a path relative to the root of the file system containing the boot entry snippet itself.

> Additionally, why must this not be an EFI setup to take this code path? You can still do copyKernels = false; on an EFI system, if $bootPath is on the root fs and efiSysMountPoint is something else.

It's unrelated to `copyKernels`: it has to do with linking the entries to `/run/boot-loader-entries` on non-EFI systems to expose the entries to systemd. In this (edge) case the BLS taken literally says to interpret paths relative to `/`, while `systemd` interprets them relative to `/run/boot-loader-entries`.
