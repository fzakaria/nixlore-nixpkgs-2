From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Tue, 29 Nov 2022 21:48:35 +0000
Message-ID: <203415.rc1035317910@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033468305@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033468305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1035317910
X-GitHub-Login: emilazy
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

Right, makes sense. How would you be extracting the tarball in the first place if you don't have approximately 2 × 800 MiB to spare initially (and could therefore delete the tarball to save the space for the copy of the initrd)? I guess you could just pipe curl into tar?
