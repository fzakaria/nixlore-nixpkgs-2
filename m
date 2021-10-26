From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-web, schildichat-desktop: init at 1.9.0-sc.1
Date: Tue, 26 Oct 2021 13:30:49 +0000
Message-ID: <142662.rc736542764@nixpkgs.nixlore.dev>
In-Reply-To: <142662.patch.a4b1a955fe76@nixpkgs.nixlore.dev>
References: <142662@nixpkgs.nixlore.dev> <142662.patch.a4b1a955fe76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142662#discussion_r736542764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix
> @@ -0,0 +1,131 @@
> [...]
> +    for icon in $out/share/element/electron/build/icons/*.png; do
> +      mkdir -p "$out/share/icons/hicolor/$(basename $icon .png)/apps"
> +      ln -s "$icon" "$out/share/icons/hicolor/$(basename $icon .png)/apps/schildichat.png"
> +    done
> +
> +    # desktop item
> +    mkdir -p "$out/share"
> +    ln -s "${desktopItem}/share/applications" "$out/share/applications"

Please use copyDeskopItems
