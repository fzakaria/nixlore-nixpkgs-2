From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Mon, 06 Mar 2023 19:41:40 +0000
Message-ID: <194594.rc1126945722@nixpkgs.nixlore.dev>
In-Reply-To: <194594.rc1125434036@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev> <194594.rc1125434036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#discussion_r1126945722
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
> @@ -12,11 +12,11 @@ with lib;
> [...]
>  
>  
> -    # Grayscale anti-aliasing for fonts
> -    fonts.fontconfig.antialias = mkDefault true;
> -    fonts.fontconfig.subpixel = {
> -      rgba = mkDefault "none";
> -      lcdfilter = mkDefault "none";
> +    # Disable font anti-aliasing, hinting, and sub-pixel rendering by default

I was referring to the comments on the `fontconfig.subpixel` options [in the NixOS manual](https://nixos.org/manual/nixos/unstable/options.html#opt-fonts.fontconfig.subpixel.lcdfilter):
- `antialias`: "At high resolution (> 200 DPI), antialiasing has no visible effect; users of such displays may want to disable this option."
- `hinting`: "[...] hinting will do nothing (at best);"
- `lcdfilter`: "LCD filtering has no visible effect; users of such displays may want to select `none`."

`fontconfig.nix` does not specify an external reference for those recommendations, and that specific wording does not come up outside NixOS in a web search, but Arch's wiki etc. have similar recommendations.

I can't find something offhand specifically from fontconfig's upstream though, their user manual just covers the configuration syntax.
