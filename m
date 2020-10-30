From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] AMI root partition table: use GPT to support >2T partitions
Date: Fri, 30 Oct 2020 18:11:23 +0000
Message-ID: <102174.rc515291560@nixpkgs.nixlore.dev>
In-Reply-To: <102174.patch.d78aa080f5ba@nixpkgs.nixlore.dev>
References: <102174@nixpkgs.nixlore.dev> <102174.patch.d78aa080f5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102174#discussion_r515291560
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -28,6 +28,9 @@
>    #   partition of reasonable size is created in addition to the root partition.
>    # For "legacy", the msdos partition table is used and a single large root
>    #   partition is created.
> +  # For "legacy+gpt", the GPT partition table is used, a 1049K no-fs partition for

1049K? I see 1MiB later on.

I would also document that it's a [BIOS Boot partition](https://en.wikipedia.org/wiki/BIOS_boot_partition), the actual human-friendly name of the partition type that parted calls "bios_grub".
