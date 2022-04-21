From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork: fix gnome not adding nixos wallpapers to list of backgrounds
Date: Thu, 21 Apr 2022 13:51:05 +0000
Message-ID: <169521.rc855208970@nixpkgs.nixlore.dev>
In-Reply-To: <169521@nixpkgs.nixlore.dev>
References: <169521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169521#discussion_r855208970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -439,6 +439,7 @@ in
>          gnome-shell-extensions
>          gnome-themes-extra
>          pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
> +        pkgs.nixos-artwork.wallpapers.simple-blue
>          pkgs.nixos-artwork.wallpapers.simple-dark-gray
>          pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom

Maybe we can remove `simple-blue` and `simple-dark-gray-bottom`, and then merge #169553 as is, allowing users to select between pure gray & dual background. I doubt the `simple-blue` and `simple-dark-gray-bottom` will be very popular and people can always just install them if they want to use them so there is no need to clutter the background list with them.
