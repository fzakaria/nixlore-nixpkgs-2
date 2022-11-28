From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 12:13:24 +0000
Message-ID: <203415.rc1033468305@nixpkgs.nixlore.dev>
In-Reply-To: <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1033468305
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
> @@ -0,0 +1,77 @@
> [...]
> +    install --mode=0644 -- "$authorizedKeysFile" "$keysDir/nixos"
> +    {
> +        (
> +            cd -- "$workDir"
> +            find overlay -print0 | cpio -o -H newc --null --quiet
> +        )
> +        cat -- "$initrd"
> +    } >"$workDir/initrd"

I recently switched to just append to the original $initrd here. This was to work-around an out-of-disk event. Also it is faster: https://github.com/nix-community/nixos-images/blob/0092c8af6cd2ae4079c6f2f9dfa3fdaa1622c709/nix/kexec-installer/module.nix#L53
