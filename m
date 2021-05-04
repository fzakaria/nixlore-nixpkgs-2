From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 0.16.0 -> 1.0.1
Date: Tue, 04 May 2021 20:50:08 +0000
Message-ID: <121722.rc626098819@nixpkgs.nixlore.dev>
In-Reply-To: <121722.rc626052798@nixpkgs.nixlore.dev>
References: <121722@nixpkgs.nixlore.dev> <121722.rc626052798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121722#discussion_r626098819
X-GitHub-Login: dotlambda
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

Actually, packages aren't supposed to bundle icon themes: https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-packaging
