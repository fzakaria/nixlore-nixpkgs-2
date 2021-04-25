From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Sun, 25 Apr 2021 07:07:17 +0000
Message-ID: <120489.rc619763796@nixpkgs.nixlore.dev>
In-Reply-To: <120489.rc619759688@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev> <120489.rc619759688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#discussion_r619763796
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

It's actually complaining about file size (three whole times for some reason). And it's just gdisk.

```
$ truncate -s 1234 test
$ gdisk test
GPT fdisk (gdisk) version 1.0.5

Warning: File size is not a multiple of 512 bytes! Misbehavior is likely!
Warning: File size is not a multiple of 512 bytes! Misbehavior is likely!
Warning: File size is not a multiple of 512 bytes! Misbehavior is likely!
```

Yeah, rounding up to the nearest MB would fix it. I think parted actually recommends that everything be 4MiB aligned at least. Best we can do is guess here anyway and 1 MB alignment seems good enough for most cases.
