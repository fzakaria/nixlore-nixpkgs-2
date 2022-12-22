From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Thu, 22 Dec 2022 01:17:14 +0000
Message-ID: <204669.rc1054993703@nixpkgs.nixlore.dev>
In-Reply-To: <204669.rc1051264229@nixpkgs.nixlore.dev>
References: <204669@nixpkgs.nixlore.dev> <204669.rc1051264229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204669#discussion_r1054993703
X-GitHub-Login: n8henrie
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

Thanks for your input. What do you think about 1a1e24d36cd4c7c33a319fbbec9f43d208eb67f9 ?

I'm not sure that `null` -> `0` makes total sense, I would think `null` -> `default` (10 secs) would make more sense, but probably more important that it be consistent with the syslinux timeout.
