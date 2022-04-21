From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork: fix gnome not adding nixos wallpapers to list of backgrounds
Date: Thu, 21 Apr 2022 18:46:38 +0000
Message-ID: <169521.rc855498162@nixpkgs.nixlore.dev>
In-Reply-To: <169521.rc855208970@nixpkgs.nixlore.dev>
References: <169521@nixpkgs.nixlore.dev> <169521.rc855208970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169521#discussion_r855498162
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

Thinking about it more, we probably do not want to include `simple-dark-gray` either. With #169553, we will list the now default dual background (for better or the worse). But I do not see much point in including any other backgrounds, unless we want to include the rest of the nixos-artwork set. If people want any of those, they can always just install them.

So could you please limit this to just the `pkgs/data/misc/nixos-artwork/wallpapers.nix` change?
