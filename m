From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 08:24:00 +0000
Message-ID: <125180.rc642889301@nixpkgs.nixlore.dev>
In-Reply-To: <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r642889301
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -312,13 +319,20 @@ in
> [...]
> +            pathsToLink = [ "/share" "/lib/gnome-panel/modules" ];
> +          };
>          in
>            assert (assertMsg namesAreUnique "Flashback WM names must be unique.");
>            map
>              (wm:
> -              pkgs.gnome.gnome-flashback.mkSessionForWm {
> -                inherit (wm) wmName wmLabel wmCommand enableGnomePanel;

It is probably better keep this explicit so that is is clearer what to update.
