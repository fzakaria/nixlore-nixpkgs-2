From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Sun, 29 Aug 2021 06:20:20 +0000
Message-ID: <133303.rc697963900@nixpkgs.nixlore.dev>
In-Reply-To: <133303.patch.dd38ae1f2c0a@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.patch.dd38ae1f2c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r697963900
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
> @@ -2,6 +2,52 @@
> [...]
> +      # Note: the XLFD font size is in decipoints.
> +      size = 2.39583 * config.services.xserver.dpi;
> +      sizeString = builtins.head (builtins.split "\\." (toString size));
> +    in
> +    {
> +      postInstall = ''
> +        alias='cursor -xfree86-cursor-medium-r-normal--0-${sizeString}-0-0-p-0-adobe-fontspecific'
> +        echo "$alias" > $out/lib/X11/fonts/Type1/fonts.alias

``` suggestion
        mkdir -p $out/lib/X11/fonts/Type1
        echo "$alias" > $out/lib/X11/fonts/Type1/fonts.alias
```
