From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Tue, 29 Nov 2022 12:30:36 +0000
Message-ID: <203415.rc1034693863@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033467030@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033467030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1034693863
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

I think newer versions also were fine but than you quite often have old distros for a while for longer than you want. The target for my kexec-installer is also a bit more open than what nixpkgs potentially has to support.
