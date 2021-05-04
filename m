From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 0.16.0 -> 1.0.1
Date: Tue, 04 May 2021 19:37:07 +0000
Message-ID: <121722.rc626052798@nixpkgs.nixlore.dev>
In-Reply-To: <121722.patch.17948bbb7bf3@nixpkgs.nixlore.dev>
References: <121722@nixpkgs.nixlore.dev> <121722.patch.17948bbb7bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121722#discussion_r626052798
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

Is that still correct with the bump to GTK4? I'm not that knowledgable about the GTK & GNOME world rn.

I only have a non-NixOS PinePhone OS, and adding that icon theme helped with making some icons show up properly. I don't know if fixing it like that was necessary / desirable when using a mobile NixOS installation.
