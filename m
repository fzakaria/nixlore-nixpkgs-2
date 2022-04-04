From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grub legacy: remove
Date: Mon, 04 Apr 2022 18:22:56 +0000
Message-ID: <167204.rc842023359@nixpkgs.nixlore.dev>
In-Reply-To: <167204.rc841979938@nixpkgs.nixlore.dev>
References: <167204@nixpkgs.nixlore.dev> <167204.rc841979938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167204#discussion_r842023359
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

Scratch that, make it `types.enum [ 1 2 ]` and add a `config.assertion` that adds a user-actionable message `mkIf`'d behing `grub.version == 1`.
