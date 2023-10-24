From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs.nix: allow disabling compression
Date: Tue, 24 Oct 2023 16:34:23 +0000
Message-ID: <256709.rc1370504720@nixpkgs.nixlore.dev>
In-Reply-To: <256709.rc1367781785@nixpkgs.nixlore.dev>
References: <256709@nixpkgs.nixlore.dev> <256709.rc1367781785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256709#discussion_r1370504720
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -512,9 +512,10 @@ in
> [...]
>                  + lib.optionalString (isSparc) "-Xbcj sparc";
> -      type = lib.types.str;
> +      type = lib.types.nullOr lib.types.str;
>        description = lib.mdDoc ''
>          Compression settings to use for the squashfs nix store.
> +        `null` disables compression.
>        '';
>        example = "zstd -Xcompression-level 6";

I feel like if we were to do that we might as well do the other suggestion of having a list of "mksquashfs extra args". And I'm still nervous about other external users that are passing this flag into `nixos/lib/make-squashfs.nix`.
