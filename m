From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 0.16.0 -> 1.0.1
Date: Wed, 05 May 2021 05:47:01 +0000
Message-ID: <121722.rc626265419@nixpkgs.nixlore.dev>
In-Reply-To: <121722.rc626052798@nixpkgs.nixlore.dev>
References: <121722@nixpkgs.nixlore.dev> <121722.rc626052798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121722#discussion_r626265419
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
> @@ -26,20 +27,23 @@ let
> [...]
>    nativeBuildInputs = [ meson ninja pkg-config wrapGAppsHook ];
>  
> -  buildInputs = [ gtk3 gnome3.adwaita-icon-theme zbar ]
> -  ++ optional tiffSupport libraw
> -  ++ optional jpgSupport graphicsmagick;
> +  buildInputs = [
> +    epoxy
> +    gnome3.adwaita-icon-theme

Oh, I didn't know that. Could you remove the icon theme as well then?

I'll build & test it on my PinePhone when I'm back from work today.
