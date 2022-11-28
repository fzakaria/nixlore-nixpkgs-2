From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 12:12:04 +0000
Message-ID: <203415.rc1033467030@nixpkgs.nixlore.dev>
In-Reply-To: <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1033467030
X-GitHub-Login: Mic92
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

I think I actually had issues with `cpio` in some linux distributions to not being able to properly pack directories. I think it were some redhat based ones and or debian ones.
