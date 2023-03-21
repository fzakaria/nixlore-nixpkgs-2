From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 12:06:08 +0000
Message-ID: <222236.rc1143274908@nixpkgs.nixlore.dev>
In-Reply-To: <222236.patch.4787ebf7ae2a@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev> <222236.patch.4787ebf7ae2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#discussion_r1143274908
X-GitHub-Login: jian-lin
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

FYI, my laptop's screen has 282 ppi (3840x2160, 15.6 inch, calculated using https://www.sven.de/dpi/), but I still need to set `antialias = true` and `subpixel.lcdfilter = "default"` to get a good font rendering. I cannot see the differences of different values of `hinting` and `rgba` though.

So I have the same question as @trofi https://github.com/NixOS/nixpkgs/pull/194594#issuecomment-1477665631:
> Are you sure disabling aliasing is a reasonable thing to do?
