From: "slwst" <slwst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Fri, 17 Feb 2023 15:09:00 +0000
Message-ID: <215693.rc1109946359@nixpkgs.nixlore.dev>
In-Reply-To: <215693.rc1108977364@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev> <215693.rc1108977364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#discussion_r1109946359
X-GitHub-Login: slwst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix b/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix
> @@ -0,0 +1,322 @@
> +{
> +  "abstract_ring" = {

Hi @SuperSandro2000!  Thanks for taking the time to review my PR 😃 This is my first contribution to NixOS and I'm really excited to be participating.

I would expect the typical user will only install one of these at a time as plymouth only supports a single boot animation to be configured.  If we download the entire repo the user will wind up with 500+mb of unused plymouth themes in their nix store.  This seems like unwanted behavior.

This approach was adapted from the nerdfonts pkg below as it has a similar problem (collection is huge, most users only want one or two).

https://github.com/NixOS/nixpkgs/tree/nixos-22.11/pkgs/data/fonts/nerdfonts

If this isn't an acceptable pattern I could shift to using a different output for each (similar to the catppuccin-cursors pkg), but the concern here is there are 80+ themes, that would be a lot of outputs...
