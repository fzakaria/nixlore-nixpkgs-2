From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 12:20:32 +0000
Message-ID: <222236.rc1143290672@nixpkgs.nixlore.dev>
In-Reply-To: <222236.rc1143274908@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev> <222236.rc1143274908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#discussion_r1143290672
X-GitHub-Login: RaitoBezarius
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

I suggest we do it incrementally, it seems like there's a need for in-depth discussion regarding this.
I think we should merge this PR and then open a new one to adjust those settings.
