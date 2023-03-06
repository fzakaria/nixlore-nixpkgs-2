From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Mon, 06 Mar 2023 19:26:37 +0000
Message-ID: <194594.rc1126928467@nixpkgs.nixlore.dev>
In-Reply-To: <194594.rc1125434078@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev> <194594.rc1125434078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#discussion_r1126928467
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
> @@ -12,11 +12,11 @@ with lib;
> [...]
> -    # Grayscale anti-aliasing for fonts
> -    fonts.fontconfig.antialias = mkDefault true;
> -    fonts.fontconfig.subpixel = {
> -      rgba = mkDefault "none";
> -      lcdfilter = mkDefault "none";
> +    # Disable font anti-aliasing, hinting, and sub-pixel rendering by default
> +    fonts.fontconfig = {
> +      antialias = mkDefault false;

That doesn't seem to be Unicode shenanigans: checking the change in that first line with an hex viewer, only the letter `n` (0x6E) is gone, the linebreak is still a single `\n`, then comes the next line's indenting spaces (0x20)

I'm feeling hopelessly confused, so I'll leave it as is and check again tomorrow, but feel free to push a commit to my PR branch fixing the nit.
