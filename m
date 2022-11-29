From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Tue, 29 Nov 2022 21:47:19 +0000
Message-ID: <203415.rc1035316907@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033467030@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033467030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1035316907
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

I suppose bundling our own cpio would solve this. I'd be curious to know if you remember what distribution had this problem though, as I wonder how you would even use a `cpio(1)` that broken for anything; even the most simple initramfs involves a few directories.
