From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Sat, 18 Mar 2023 18:30:30 +0000
Message-ID: <221692.rc1141086086@nixpkgs.nixlore.dev>
In-Reply-To: <221692.rc1141000219@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.rc1141000219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1141086086
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29552,6 +29552,12 @@ with pkgs;
>  
>    grisbi = callPackage ../applications/office/grisbi { gtk = gtk3; };
>  
> +  gscreenshot = callPackage ../applications/graphics/gscreenshot {
> +    inherit (python310Packages) buildPythonApplication pillow pygobject3
> +    setuptools xlib;
> +    inherit xclip xdg-utils;
> +  };

For an X11 and Wayland version, I think you could do e.g: the default version is X11, and add a `gscreenshot-wayland` which overrides some of the arguments. However I don't really know the usual way this is handled in nixpkgs, I would defer to somebody more knowledgeable.
