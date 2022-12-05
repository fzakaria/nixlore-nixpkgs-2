From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Mon, 05 Dec 2022 01:07:29 +0000
Message-ID: <203641.rc1039067973@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1039067973
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -70,6 +82,13 @@
>  , # Disk image format, one of qcow2, qcow2-compressed, vdi, vpc, raw.
>    format ? "raw"
>  
> +  # Whether to fix partitions GUIDs/UUIDs to arbitrary values.
> +  # Also, to fix last time checked of the ext4 partition if fsType = ext4.
> +, deterministic ? true
> +
> +  # GUID used for root partition

Is this a *Partition Unique Identifier* for use with `deterministic`?
