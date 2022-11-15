From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Tue, 15 Nov 2022 19:57:36 +0000
Message-ID: <201359.rc1023205578@nixpkgs.nixlore.dev>
In-Reply-To: <201359.patch.c156bdf40d2f@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev> <201359.patch.c156bdf40d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#discussion_r1023205578
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -309,7 +308,7 @@ let
>              --set MOZ_ALLOW_DOWNGRADE 1 \
>              --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
>              --suffix XDG_DATA_DIRS : '${gnome.adwaita-icon-theme}/share' \
> -            ${lib.optionalString forceWayland "--set MOZ_ENABLE_WAYLAND 1"} \
> +            --set MOZ_ENABLE_WAYLAND 1

Missing backslash.  Without it it won't start.
