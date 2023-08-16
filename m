From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Wed, 16 Aug 2023 02:48:04 +0000
Message-ID: <249218.rc1295325506@nixpkgs.nixlore.dev>
In-Reply-To: <249218.rc1295256593@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.rc1295256593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1295325506
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -185,33 +188,25 @@ let
> [...]
> +      "800x1280"
>        "800x600"
>        "auto"
>      ]}
>  
> -    # Fonts can be loaded?
> -    # (This font is assumed to always be provided as a fallback by NixOS)
> -    if loadfont (\$root)/EFI/boot/unicode.pf2; then

It's not needed anymore, as this was for the "gfxterm"-based menu, and instead we rely on the UEFI intrinsic console output.
