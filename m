From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Sun, 25 Apr 2021 06:34:14 +0000
Message-ID: <120489.rc619759688@nixpkgs.nixlore.dev>
In-Reply-To: <120489.patch.7b8b3fab6dce@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev> <120489.patch.7b8b3fab6dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#discussion_r619759688
X-GitHub-Login: numinit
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

This isn't necessarily a multiple of 512 bytes and makes fdisk/gdisk complain. parted seems to ignore it, but probably still a good idea to round up to the next highest blockSize here.
