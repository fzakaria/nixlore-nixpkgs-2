From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Sat, 20 Jun 2020 21:39:16 +0000
Message-ID: <91195.rc443161836@nixpkgs.nixlore.dev>
In-Reply-To: <91195.patch.bd8137aef1a5@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev> <91195.patch.bd8137aef1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#discussion_r443161836
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -95,7 +96,9 @@ addEntry() {
> [...]
>      echo "  LINUX ../nixos/$(basename $kernel)"
>      echo "  INITRD ../nixos/$(basename $initrd)"
> -    if [ -d "$dtbDir" ]; then
> +    if [ -n "$dtbName" ]; then
> +        echo "  FDT ../nixos/$(basename $dtbs)/${dtbName}.dtb"
> +    elif [ -d "$dtbDir" ]; then
>          echo "  FDTDIR ../nixos/$(basename $dtbs)"
>      fi

The logic here seems a bit screwy. I think the script's `-n` option should fail if `dtbDir` ends up not set.
