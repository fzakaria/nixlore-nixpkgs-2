From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Sun, 25 Apr 2021 19:11:09 +0000
Message-ID: <120489.rc619861865@nixpkgs.nixlore.dev>
In-Reply-To: <120489.rc619759688@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev> <120489.rc619759688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#discussion_r619861865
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

Right, this warning is probably a non-issue if it is on a disk image:

 - https://sourceforge.net/p/gptfdisk/code/ci/eae9f7e2e1470ed2d5bc029180aa2adc88fbc4a7/tree/diskio-unix.cc#l496
 - https://sourceforge.net/p/gptfdisk/code/ci/eae9f7e2e1470ed2d5bc029180aa2adc88fbc4a7/tree/diskio-unix.cc#l493

Hmm... Though it would mean that the backup GPT at the end of the disk is not at LBAEND-33, but rather LBAEND-34, since it rounded down the amount of sectors. BUT, again this is a non-issue since when `dd`'ing the disk image to the actual device, the device will always be bigger, and that the backup GPT will invariably not be at the end sector.
