From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: fix broken EFI image builds
Date: Sat, 24 Apr 2021 19:40:39 +0000
Message-ID: <120251.rc619700503@nixpkgs.nixlore.dev>
In-Reply-To: <120251.rc619691933@nixpkgs.nixlore.dev>
References: <120251@nixpkgs.nixlore.dev> <120251.rc619691933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120251#discussion_r619700503
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -302,9 +302,23 @@ in pkgs.vmTools.runInLinuxVM (
> [...]
>  
> +
> +      ${optionalString (partitionTableType == "efi" || partitionTableType == "hybrid") ''
> +        # This is needed for systemd-boot to find ESP from inside runInLinuxVM
> +        mkdir /dev/block
> +        ln -s /dev/vda1 /dev/block/254:1
> +      ''}
> +

I think that these already exist in on-efi boot though. Which is why I'm still confused, it feels like some other component of the system should have been in charge of this setup?
