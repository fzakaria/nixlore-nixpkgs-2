From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Sat, 24 Dec 2022 05:23:24 +0000
Message-ID: <204669.rc1056741302@nixpkgs.nixlore.dev>
In-Reply-To: <204669.patch.7e1a3e4a8f6c@nixpkgs.nixlore.dev>
References: <204669@nixpkgs.nixlore.dev> <204669.patch.7e1a3e4a8f6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204669#discussion_r1056741302
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -77,6 +77,16 @@ let
> [...]
> +  # null means max timeout (infinity)
> +  # 0 means disable timeout
> +  grubEfiTimeout = if config.boot.loader.timeout == null then
> +      -1
> +    else
> +      config.boot.loader.timeout;
> +
> +  max = x: y: if x > y then x else y;

```suggestion
```
