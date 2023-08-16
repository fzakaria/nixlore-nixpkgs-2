From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Wed, 16 Aug 2023 17:03:21 +0000
Message-ID: <249218.rc1296198712@nixpkgs.nixlore.dev>
In-Reply-To: <249218.rc1295412383@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.rc1295412383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1296198712
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
> @@ -1,12 +1,12 @@
> [...]
> +{ lib, ... }:
>  
>  {
>    imports = [ ./installation-cd-graphical-base.nix ];
>  
>    isoImage.edition = "gnome";
> -  isoImage.graphicalGrub = true;
> +  isoImage.forceTextMode = lib.mkDefault false;

Yes, but I'm not changing the semantics that were added here.

AFAIUI this was to keep the fancier menu interface when it had been disabled for the other isos. So in the off-chance it gets disabled again, this will be kept, just like it was.
