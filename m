From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Thu, 22 Dec 2022 02:33:41 +0000
Message-ID: <204669.rc1055029905@nixpkgs.nixlore.dev>
In-Reply-To: <204669.rc1054994749@nixpkgs.nixlore.dev>
References: <204669@nixpkgs.nixlore.dev> <204669.rc1054994749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204669#discussion_r1055029905
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -76,6 +76,12 @@ let
>      else
>        max (config.boot.loader.timeout * 10) 1;
>  
> +  # Timeout in grub is in seconds.
> +  # 0 boots the default target immediately, -1 waits forever.
> +  grubEfiTimeout = if config.boot.loader.timeout == null then
> +      0

Yes, therefore, it's wrong, see my comment above, the description of `boot.loader.timeout` explicitly say that `null` means **infinite** wait, not **zero wait**.

If syslinux does it wrong, it's a problem, albeit not this PR's one :P and we should fix it / open an issue to track it.
