From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Fri, 25 Sep 2020 06:08:02 +0000
Message-ID: <98629.rc494766708@nixpkgs.nixlore.dev>
In-Reply-To: <98629.rc494460598@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev> <98629.rc494460598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#discussion_r494766708
X-GitHub-Login: lheckemann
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

I don't think so; most modules we currently have will ignore any config if `enable` is set to false. That said, `fonts.fontconfig.enable` isn't a sibling of `fonts.enableDefaultFonts`, so maybe we should indeed have `enableDefaultFonts` imply `enable` (either automatically, or by throwing an error, or not even forcing it, just producing a warning). Likewise for `fonts.fonts` being nonempty.
