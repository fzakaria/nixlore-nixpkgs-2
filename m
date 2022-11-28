From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 21:32:04 +0000
Message-ID: <203415.rc1034067770@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033467030@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033467030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1034067770
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
> @@ -0,0 +1,77 @@
> [...]
> +    workDir=$(mktemp -d --tmpdir nixos-kexec-initrd.XXXXXXXXXX)
> +    keysDir=$workDir/overlay/etc/ssh/authorized_keys.d
> +    mkdir -p -- "$keysDir"
> +    install --mode=0644 -- "$authorizedKeysFile" "$keysDir/nixos"
> +    {
> +        (
> +            cd -- "$workDir"
> +            find overlay -print0 | cpio -o -H newc --null --quiet

Hmm, did you maybe give it a directory name without the entire tree of file names inside? I'd be surprised if `cpio` was that nonfunctional on any major distro, since it'll usually be used for assembling the native initramfs. For what it's worth I tested this on Ubuntu 22.04.
