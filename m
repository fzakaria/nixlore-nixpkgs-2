From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Sun, 25 Apr 2021 06:57:44 +0000
Message-ID: <120489.rc619762643@nixpkgs.nixlore.dev>
In-Reply-To: <120489.rc619759688@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev> <120489.rc619759688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#discussion_r619762643
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -235,12 +255,45 @@ let format' = format; in let
> [...]
> +      numInodes=$(find . | wc -l)
> +      # Convert to bytes, inodes take two blocks each!
> +      diskUsage=$(( (diskUsage + 2 * numInodes) * ${blockSize} ))
> +      # Then increase the required space to account for the reserved blocks.
> +      fudge=$(compute_fudge $diskUsage)
> +      requiredFilesystemSpace=$(( diskUsage + fudge ))
> +
> +      diskSize=$(( requiredFilesystemSpace  + additionalSpace ))

This probably would be wrong.

What I assume it complains about is the partitions starting/ending unaligned, and not necessarily on sector size (commonly 512 bytes). I believe the alignment by default is 1MiB? Though alignment is actually a property of the block device being partitioned! Doing any alignment on an image might actually end up wrong!

For this, we'd need to re-do the whole disk image build logic to actually work with discrete filesystem images that we *then* place as partitions into a larger disk image.

Right now, we're actually trying to carve a hole into a bigger image we *hope* we're making big enough. Well, we're doing less of it with this PR.

Though I guess rounding up to the nearest megabyte is a clean way to avoid this warning, and ending up with a most likely correct result with regard to alignment.
