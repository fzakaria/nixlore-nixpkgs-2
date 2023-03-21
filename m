From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 12:19:16 +0000
Message-ID: <222236.rc1143289203@nixpkgs.nixlore.dev>
In-Reply-To: <222236.rc1143274908@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev> <222236.rc1143274908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#discussion_r1143289203
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
> @@ -69,13 +43,30 @@ in
> [...]
> -    { fonts.fonts = mkIf config.services.xserver.enable defaultXFonts; }
> +    { fonts.fonts = mkIf cfg.enableDefaultFonts defaultFonts; }
> +    (mkIf cfg.optimizeForVeryHighDPI {
> +      services.xserver.upscaleDefaultCursor = mkDefault true;
> +      fonts.fontconfig = {
> +        antialias = mkDefault false;
> +        hinting.enable = mkDefault false;
> +        subpixel.lcdfilter = mkDefault "none";

It's the recommended default (both in the NixOS manual and various online sources, see original PR discussion) and it seems to work best for *most* users.

At the end of the day, font rendering must conform to individual users' needs and subjective experiences (no two persons see and interpret written text quite the same way) so making it an easily-overridden default was pretty deliberate.
Of course if there's good evidence antialiasing is better for most users, we should have it on.

A good value for `lcdfilter` is harder to "guess" : something other than `none` should match the LCD panel's orientation, and even panels integrated into laptops etc. may be mounted sideways; it seems not to be uncommon, since designers can then use panels originally meant for use in tablets.  :grimacing:
