From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-text-editor: init at 41.1
Date: Fri, 31 Dec 2021 02:37:23 +0000
Message-ID: <152739.rc776911492@nixpkgs.nixlore.dev>
In-Reply-To: <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
References: <152739@nixpkgs.nixlore.dev> <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152739#discussion_r776911492
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix b/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    desktop-file-utils
> +    itstool
> +    libxml2 # for xmllint
> +    meson
> +    ninja
> +    pkg-config
> +    python3
> +    wrapGAppsHook

Maybe we can use `wrapGAppsHook4`? We can do `substituteInPlace build-aux/meson/postinstall.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"`, though I noticed that the file has been [dropped](https://gitlab.gnome.org/GNOME/gnome-text-editor/-/commit/0a9bca3e6460435ca8a2c96e4a6af7ef920465d4) in `main`.
