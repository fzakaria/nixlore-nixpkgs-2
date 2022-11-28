From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 21:33:09 +0000
Message-ID: <203415.rc1034070911@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033470921@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033470921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1034070911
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

`systemctl kexec` should just be performing a normal shutdown procedure and then invoking the same system calls that `kexec(8)` does. All I can think of is that it perhaps uninitializes some hardware that breaks the kernel boot? But then the NixOS kernel probably wouldn't work without kexec, either.
