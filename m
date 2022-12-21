From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Wed, 21 Dec 2022 21:05:30 +0000
Message-ID: <204669.rc1054837439@nixpkgs.nixlore.dev>
In-Reply-To: <204669.rc1051264229@nixpkgs.nixlore.dev>
References: <204669@nixpkgs.nixlore.dev> <204669.rc1051264229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204669#discussion_r1054837439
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

Perhaps I should change to use similar logic as syslinuxTimeout (coercing `null` to `0`)? (https://github.com/NixOS/nixpkgs/blob/c4208e83e9146977762ce3185164a381a65434ce/nixos/modules/installer/cd-dvd/iso-image.nix#L74)
