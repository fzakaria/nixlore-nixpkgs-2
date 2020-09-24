From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Thu, 24 Sep 2020 16:40:17 +0000
Message-ID: <98629.rc494460598@nixpkgs.nixlore.dev>
In-Reply-To: <98629.patch.12075cee2100@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev> <98629.patch.12075cee2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#discussion_r494460598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fontconfig-default-fonts.nix b/nixos/tests/fontconfig-default-fonts.nix
> @@ -8,6 +8,7 @@ import ./make-test-python.nix ({ lib, ... }:
>    ];
>  
>    machine = { config, pkgs, ... }: {
> +    fonts.fontconfig.enable = true;
>      fonts.enableDefaultFonts = true; # Background fonts
>      fonts.fonts = with pkgs; [

I wonder what happens when you use `fonts.fonts` or `enableDefaultFonts` but maybe `fonts.fontconfig.enable` isn't `true`? Would it be worth making sure that doesn't happen?
