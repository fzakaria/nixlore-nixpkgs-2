From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Sat, 24 Dec 2022 18:10:58 +0000
Message-ID: <207038.rc1056860419@nixpkgs.nixlore.dev>
In-Reply-To: <207038.rc1056811428@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.rc1056811428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056860419
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,181 @@
> [...]
> +This partition has no ESP partition, it is unsuitable for EFI boot which requires an ESP partition, but it can work with CSM (Compatibility Support Module) which emulates BIOS for UEFI.
> +
> +#### `efi`
> +
> +This partition table type uses GPT and:
> +
> +- creates an FAT32 ESP partition from 8MiB to specified `bootSize` parameter (256MiB by default), set it bootable ;
> +- create a primary ext4 partition starting after the boot one and extending to the full disk image

I feel like it's important to keep `primary` as this is a technical explanation and the partition is neither extended neither logical.
