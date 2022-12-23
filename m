From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Fri, 23 Dec 2022 16:13:20 +0000
Message-ID: <207038.rc1056464204@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056464204
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,181 @@
> [...]
> +This partition table type uses GPT and:
> +
> +- create a "no filesystem" partition from 1MiB to 2MiB ;
> +- set `bios_grub` flag on this "no filesystem" partition, which marks it as a [GRUB BIOS partition](https://www.gnu.org/software/parted/manual/html_node/set.html) ;
> +- create a primary ext4 partition starting at 2MiB and extending to the full disk image ;
> +- perform optimal alignments checks on each partition
> +
> +This partition has no ESP partition, it is unsuitable for EFI boot which requires an ESP partition, but it can work with CSM (Compatibility Support Module) which emulates BIOS for UEFI.

```suggestion
This partition layout is unsuitable for UEFI boot, because it has no ESP partition. It can work with CSM (Compatibility Support Module) which emulates legacy (BIOS) boot for UEFI.
```
