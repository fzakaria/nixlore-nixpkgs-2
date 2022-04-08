From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grub legacy: remove
Date: Fri, 08 Apr 2022 19:15:09 +0000
Message-ID: <167204.rc846413186@nixpkgs.nixlore.dev>
In-Reply-To: <167204.rc841979938@nixpkgs.nixlore.dev>
References: <167204@nixpkgs.nixlore.dev> <167204.rc841979938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167204#discussion_r846413186
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -843,6 +814,7 @@ in
>  
>          See the boot.initrd.secrets option documentation for more information.
>        '')
> +      (mkRemovedOptionModule [ "boot" "loader" "grub" "version" ] "Support for version 0.9x of GRUB was removed after being unsupported upstream for around a decade")

We probably will want to do `types.enum [ 1 2 ]` either way, but *somehow* only keep the config generation codepath alive for grub 1; e.g. still dropping all packages and all other use cases except config generation.

It might even be worth it to split the grub 1 and 2 config generations? I'm not even sure it really needed to be implemented through the same script, they are different enough that we should consider them two distinct bootloaders.
