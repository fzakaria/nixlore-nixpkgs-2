From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs.nix: allow disabling compression
Date: Sat, 21 Oct 2023 18:48:06 +0000
Message-ID: <256709.rc1367781785@nixpkgs.nixlore.dev>
In-Reply-To: <256709.patch.5a718794d0f5@nixpkgs.nixlore.dev>
References: <256709@nixpkgs.nixlore.dev> <256709.patch.5a718794d0f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256709#discussion_r1367781785
X-GitHub-Login: SuperSandro2000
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

```suggestion
      example = "-comp zstd -Xcompression-level 6";
```
would it make things easier if we just removed the default -compo and allowed to set this to empty string?
