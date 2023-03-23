From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Thu, 23 Mar 2023 12:07:06 +0000
Message-ID: <222236.rc1146084456@nixpkgs.nixlore.dev>
In-Reply-To: <222236.patch.4787ebf7ae2a@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev> <222236.patch.4787ebf7ae2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#discussion_r1146084456
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
> @@ -69,13 +43,32 @@ in
> [...]
>        };
>  
> +      optimizeForVeryHighDPI = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Optimize configuration for very high-density (>200 DPI) displays:
> +            - disable subpixel anti-aliasing

FWIW I don't think the description of the option accurately corresponds to the what it currently does. As far as I understand, the option to disable subpixel anti-aliasing is `fonts.fontconfig.subpixel.rgba = "none"`, not `fonts.fontconfig.antialiasing = false`. The latter disables all anitialiasing and not just subpixel, and it might not be what you meant to do (or maybe the just the description needs to be updated if this indeed was intentional).

To provide some context, on my screen with around 200 DPI disabling antialiasing completely made the fonts extremely ragged and hard to read, but I don't know about higher density screens with e.g. 300 DPI and more.
