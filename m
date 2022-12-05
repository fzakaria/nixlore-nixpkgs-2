From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Mon, 05 Dec 2022 01:07:03 +0000
Message-ID: <203641.rc1039067884@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1039067884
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

(More general task than for this line)

Be mindful of the confusing confusion that can happen with:

 - GPT Partition **Unique Identifier** [in the form of a UUID/GUID]
 - GPT Partition **Type** identifier [in the form for a GUID]
 - Filesystem **Unique Identifier** [filesystem dependent]

Can you ensure **every** instance of wording around those is properly identified to not be confused with one eachother? For example, never use the short form "partition guid" or worse, guid or uuid; but always *partition unique identifier*, *partition type identifier* and *filesystem unique identifier*?

Not necessarily for your own sake, but for the sake of everyone else re-reading this.
