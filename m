From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Mon, 06 Mar 2023 19:51:13 +0000
Message-ID: <194594.rc1126957302@nixpkgs.nixlore.dev>
In-Reply-To: <194594.rc1125434078@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev> <194594.rc1125434078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#discussion_r1126957302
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

"Mystery" solved: I am being very sleepy and `\w` is not whitespace but "word characters" in POSIX ERE syntax.

... and `rg` confirms there's not trailing whitespace  :sweat_smile:
