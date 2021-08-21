From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] AWS AMI: Make the serial console access useful.
Date: Sat, 21 Aug 2021 23:21:27 +0000
Message-ID: <134981.rc693413185@nixpkgs.nixlore.dev>
In-Reply-To: <134981.rc693331491@nixpkgs.nixlore.dev>
References: <134981@nixpkgs.nixlore.dev> <134981.rc693331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134981#discussion_r693413185
X-GitHub-Login: grahamc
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

I'm going to merge as-is, we could make another PR around fancifying the serial config? Luckily this won't be so much of an annoyance soon as EFI obviates this stuff.
