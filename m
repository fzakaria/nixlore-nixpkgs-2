From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docs: updated MBR partitioning steps
Date: Thu, 25 Aug 2022 21:53:04 +0000
Message-ID: <188314.rc955452473@nixpkgs.nixlore.dev>
In-Reply-To: <188314.patch.c9627929279e@nixpkgs.nixlore.dev>
References: <188314@nixpkgs.nixlore.dev> <188314.patch.c9627929279e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188314#discussion_r955452473
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -183,7 +183,13 @@ update /etc/fstab.
>      # parted /dev/sda -- mkpart primary 1MB -8GB
>      ```
>  
> -3.  Finally, add a *swap* partition. The size required will vary
> +3.  Set the *root* partition's boot flag to on. This allows the disk to be booted from.

It's the partition with the bootloader installed into it.

In this example, this is the only partition with a filesystem on it, so root and boot partitions are the same.

But putting the emphasis on the `root` partition is confusing, especially for people who are used to having a boot partition and root partition.
