From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Mon, 30 Aug 2021 14:09:06 +0000
Message-ID: <133303.rc698520586@nixpkgs.nixlore.dev>
In-Reply-To: <133303.rc697963900@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.rc697963900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r698520586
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

@osslate
You can disable the offending code in the meantime `services.xserver.dpi = lib.mkForce null`.

This will bypass the evaluation.
