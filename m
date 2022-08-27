From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: add missing config for Xft.hintstyle
Date: Sat, 27 Aug 2022 21:22:34 +0000
Message-ID: <188539.rc956625020@nixpkgs.nixlore.dev>
In-Reply-To: <188539.patch.c5b6df912b8e@nixpkgs.nixlore.dev>
References: <188539@nixpkgs.nixlore.dev> <188539.patch.c5b6df912b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188539#discussion_r956625020
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -24,7 +24,7 @@ let
>      Xft.lcdfilter: lcd${fontconfig.subpixel.lcdfilter}
>      Xft.hinting: ${if fontconfig.hinting.enable then "1" else "0"}
>      Xft.autohint: ${if fontconfig.hinting.autohint then "1" else "0"}
> -    Xft.hintstyle: hintslight
> +    Xft.hintstyle: hint${fontconfig.hinting.style}

Shouldn't it be?
```suggestion
    Xft.hintstyle: ${fontconfig.hinting.style}
```
