From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Tue, 20 Dec 2022 20:43:29 +0000
Message-ID: <207038.rc1053731336@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1053731336
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -70,6 +82,22 @@
> [...]
> +  #   - GPT Disk Unique Identifier (diskGUID)
> +  #   - GPT Partition Unique Identifier: depends on the layout, root partition UUID can be controlled through `rootGPUID` option
> +  #   - GPT Partition Type Identifier: fixed according to the layout, e.g. ESP partition, etc. through `parted` invocation.
> +  #   - Filesystem Unique Identifier when fsType = ext4 for *root partition*.
> +  # BIOS/MBR support is "best effort" at the moment.
> +  # Boot partitions may not be deterministic.
> +  # Also, to fix last time checked of the ext4 partition if fsType = ext4.
> +, deterministic ? true

Is there a case where we don't want deterministic file images?
