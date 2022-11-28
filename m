From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 21:32:31 +0000
Message-ID: <203415.rc1034068128@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033468305@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033468305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1034068128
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

Strangely enough, prepending is actually required here as-is; initially I was appending the overlay cpio, but I found that the kernel wouldn't include it (at least on my AArch64 test system) when appended to a zstd-compressed initrd. Compressing the overlay makes appending work, but between the choice of an additional dependency just to compress a few bytes and prepending I picked the latter. So we would have to depend on or bundle `zstd(1)` to do this.

Between that and the fact that repeated runs (e.g. if you pick the wrong keys the first time) would conflict with each other if modifying in-place (I'm not sure how such duplicate paths are resolved by the kernel) I'm inclined to keep it as-is, but I guess it means a more annoying bootstrap on systems that can't spare ~800 MiB of either disk or RAM. (In most cases you could just delete the tarball to free up the necessary space, under the assumption that you already needed twice the storage to unpack it in the first place.)
