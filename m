From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] AWS AMI: Make the serial console access useful.
Date: Sat, 21 Aug 2021 19:11:55 +0000
Message-ID: <134981.rc693390365@nixpkgs.nixlore.dev>
In-Reply-To: <134981.rc693331491@nixpkgs.nixlore.dev>
References: <134981@nixpkgs.nixlore.dev> <134981.rc693331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134981#discussion_r693390365
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -63,7 +71,12 @@ in
>      boot.loader.grub.extraPerEntryConfig = mkIf (!cfg.hvm) "root (hd0)";
>      boot.loader.grub.efiSupport = cfg.efi;
>      boot.loader.grub.efiInstallAsRemovable = cfg.efi;
> -    boot.loader.timeout = 0;
> +    boot.loader.timeout = 1;
> +    boot.loader.grub.extraConfig = ''
> +      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1

Not sure about enabling by default, as I don't recall whether GRUB will forcibly print a problematic warning/error message like it does for some "non-error" cases.

Though +1 for an option.
