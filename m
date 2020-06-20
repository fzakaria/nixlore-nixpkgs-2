From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Sat, 20 Jun 2020 22:37:19 +0000
Message-ID: <91195.rc443164974@nixpkgs.nixlore.dev>
In-Reply-To: <91195.patch.bd8137aef1a5@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev> <91195.patch.bd8137aef1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#discussion_r443164974
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -96,7 +97,12 @@ addEntry() {
> [...]
>      if [ -d "$dtbDir" ]; then
> -        echo "  FDTDIR ../nixos/$(basename $dtbs)"
> +        # if a dtbName was specified explicitly, use that, else use FDTDIR
> +        if [ -n "$dtbName" ]; then
> +            echo "  FDT ../nixos/$(basename $dtbs)/${dtbName}.dtb"
> +        else
> +            echo "  FDTDIR ../nixos/$(basename $dtbs)"
> +        fi

This is a bit better than the previous, but has the fatal flaw of not failing if `-n` is given, but `$dtbDir` isn't a thing.

I guess in a new `else` branch, fail on `[ -n "$dtbName" ]` wasn't given.

This is all assuming we want to fail the build when the user **asks** for a FDT and it won't add the line.
