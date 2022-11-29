From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Tue, 29 Nov 2022 21:48:48 +0000
Message-ID: <203415.rc1035318043@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033470921@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033470921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1035318043
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
> @@ -0,0 +1,77 @@
> [...]
> +    --initrd="$initrd" \
> +    --append="$kernelParams" \
> +    -- "$kexecTree/kernel"
> +
> +cleanup
> +
> +if [[ -d /run/systemd/system ]] && command -v systemctl >/dev/null; then
> +    systemctl kexec

I'm pretty sure this only applies to automatically determining the kernel to load with the UEFI [Boot Loader Interface](https://systemd.io/BOOT_LOADER_INTERFACE/) (hence "Automatic loading works only ..."). We load the kernel manually ourselves before calling `systemctl kexec` so it shouldn't be a problem.
