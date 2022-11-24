From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-software: fix hardcoded flatpak path in launchers
Date: Thu, 24 Nov 2022 23:23:14 +0000
Message-ID: <200873.rc1031907471@nixpkgs.nixlore.dev>
In-Reply-To: <200873.rc1031850248@nixpkgs.nixlore.dev>
References: <200873@nixpkgs.nixlore.dev> <200873.rc1031850248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200873#discussion_r1031907471
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-software/default.nix b/pkgs/desktops/gnome/core/gnome-software/default.nix
> @@ -59,6 +59,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # By default Flatpaks installed through gnome-software have the full Nix
> +  # store path hardcoded into the launcher/desktop file. After that version
> +  # of Flatpak has been garbage-collected they stop working.
> +  # The same fix is already applied to the flatpak binary itself.
> +  preFixup = "gappsWrapperArgs+=(--set FLATPAK_BINARY flatpak)";

Done
