From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Mon, 26 Apr 2021 00:59:45 +0000
Message-ID: <120489.rc619912709@nixpkgs.nixlore.dev>
In-Reply-To: <120489.rc619906631@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev> <120489.rc619906631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#discussion_r619912709
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -235,12 +255,45 @@ let format' = format; in let
> [...]
> +        reservedSpace=0
>        ''}
> -      diskSize=$(( $(set -- $(du -d0 $root); echo "$1") + $additionalSpace ))
> -      truncate -s "$diskSize"K $diskImage
> +      additionalSpace=$(( $(numfmt --from=iec '${additionalSpace}') + reservedSpace ))
> +
> +      # Compute required space in filesystem blocks
> +      diskUsage=$(find . ! -type d -exec 'du' '--apparent-size' '--block-size' "${blockSize}" '{}' ';' | cut -f1 | sum_lines)

This inodes accounting comes from a contributor who's not contributing anymore. I don't know the details. But I assume they take as much space as files. Directories and symlinks have distinct inodes when listing them with `ls -i`.
