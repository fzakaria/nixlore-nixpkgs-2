From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 11:19:53 +0000
Message-ID: <125180.rc643011372@nixpkgs.nixlore.dev>
In-Reply-To: <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r643011372
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> @@ -155,15 +156,38 @@ let
> [...]
> +            dontInstall = true;
> +            dontWrapGApps = true; # We want to do the wrapping ourselves.
> +
> +            preFixup = ''
> +              makeWrapper ${gnome-session}/bin/gnome-session $out \
> +                --add-flags "--session=gnome-flashback-${wmName}" \
> +                --set-default XDG_CURRENT_DESKTOP 'GNOME-Flashback:GNOME' \
> +                --prefix XDG_DATA_DIRS : '${wmApplication}/share:${gnomeSession}/share:${gnome.gnome-flashback}/share:${gnome-panel}/share' \

`lib.makeSearchPath` might reduce the repetition.
