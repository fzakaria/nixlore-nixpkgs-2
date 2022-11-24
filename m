From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-software: fix hardcoded flatpak path in launchers
Date: Thu, 24 Nov 2022 21:24:45 +0000
Message-ID: <200873.rc1031850248@nixpkgs.nixlore.dev>
In-Reply-To: <200873.patch.830f62d09c7b@nixpkgs.nixlore.dev>
References: <200873@nixpkgs.nixlore.dev> <200873.patch.830f62d09c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200873#discussion_r1031850248
X-GitHub-Login: jtojnar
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

If we were to use this workaround for now, it should be formatted as follows to make `git blame` easier and the reduce the chance of comment getting out of sync:

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      # By default Flatpaks installed through gnome-software have the full Nix
      # store path hardcoded into the launcher/desktop file. After that version
      # of Flatpak has been garbage-collected they stop working.
      # The same fix is already applied to the flatpak binary itself.
      --set FLATPAK_BINARY flatpak
    )
  '';
```

And be placed according to https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md.
