From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] AMI root partition table: use GPT to support >2T partitions
Date: Fri, 30 Oct 2020 19:16:01 +0000
Message-ID: <102174.rc515322605@nixpkgs.nixlore.dev>
In-Reply-To: <102174.rc515291560@nixpkgs.nixlore.dev>
References: <102174@nixpkgs.nixlore.dev> <102174.rc515291560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102174#discussion_r515322605
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -28,6 +28,9 @@
>    #   partition of reasonable size is created in addition to the root partition.
>    # For "legacy", the msdos partition table is used and a single large root
>    #   partition is created.
> +  # For "legacy+gpt", the GPT partition table is used, a 1049K no-fs partition for

Yes, I was surprised by this too.

Check out out what parted has to say:

```
Disk /build/nixos.raw: 2147MB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags:

Number  Start   End     Size    File system  Name     Flags
 1      1049kB  2097kB  1049kB               no-fs    bios_grub
 2      2097kB  2146MB  2144MB  ext4         primary
```
