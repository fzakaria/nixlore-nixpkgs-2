From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Thu, 27 May 2021 23:06:24 +0000
Message-ID: <113957.rc641028326@nixpkgs.nixlore.dev>
In-Reply-To: <113957.patch.424cd7d999bb@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.patch.424cd7d999bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r641028326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -312,13 +330,13 @@ in
> [...]
>          }) cfg.flashback.customSessions);
>  
> -        # gnome-panel needs these for menu applet
> -        environment.sessionVariables.XDG_DATA_DIRS = [ "${pkgs.gnome.gnome-flashback}/share" ];
> -        # TODO: switch to sessionVariables (resolve conflict)
> -        environment.variables.XDG_CONFIG_DIRS = [ "${pkgs.gnome.gnome-flashback}/etc/xdg" ];
> +      # gnome-panel needs these for menu applet
> +      environment.sessionVariables.XDG_DATA_DIRS = [ "${pkgs.gnome3.gnome-flashback}/share" ];

This needs to be changed back to `gnome.
