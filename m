From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Thu, 22 Dec 2022 01:20:41 +0000
Message-ID: <204669.rc1054994954@nixpkgs.nixlore.dev>
In-Reply-To: <204669.rc1051264229@nixpkgs.nixlore.dev>
References: <204669@nixpkgs.nixlore.dev> <204669.rc1051264229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204669#discussion_r1054994954
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -286,7 +286,7 @@ let
>      if serial; then set with_serial=yes ;fi
>      export with_serial
>      clear
> -    set timeout=10
> +    set timeout=${toString config.boot.loader.timeout}

I think, null should be "no timeout", so infinite wait IMHO, see docs about the option:
`Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.`
