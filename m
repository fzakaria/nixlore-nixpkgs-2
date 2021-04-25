From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Sun, 25 Apr 2021 19:26:49 +0000
Message-ID: <120489.rc619863853@nixpkgs.nixlore.dev>
In-Reply-To: <120489.rc619759688@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev> <120489.rc619759688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#discussion_r619863853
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

And it is done in https://github.com/NixOS/nixpkgs/pull/120489/commits/7b8b3fab6dce5357c14fc435b436514fc985f0f7
