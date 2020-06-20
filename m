From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Sat, 20 Jun 2020 21:43:39 +0000
Message-ID: <91195.rc443162083@nixpkgs.nixlore.dev>
In-Reply-To: <91195.rc443161836@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev> <91195.rc443161836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#discussion_r443162083
X-GitHub-Login: flokli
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

right - but once `-n` is set, we'd still need to pick up from `dtbDir`.
