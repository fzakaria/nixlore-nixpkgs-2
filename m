From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 18:04:59 +0000
Message-ID: <116544.rc595419555@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.91fad635f070@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.91fad635f070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595419555
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -33,11 +33,12 @@ stdenv.mkDerivation rec {
> [...]
>      pango cairo libinput libcap pam gdk-pixbuf librsvg
> -    wlroots wayland-protocols
> +    wlroots wayland-protocols libdrm
>    ];
>  
>    mesonFlags = [
>      "-Ddefault-wallpaper=false"
> +    "-Dauto_features=auto"

We should avoid that. Features that we don't want should be disabled explicitly.
