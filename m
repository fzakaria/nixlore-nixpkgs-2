From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic-2: add desktop item
Date: Tue, 16 Nov 2021 17:53:22 +0000
Message-ID: <139447.rc750526421@nixpkgs.nixlore.dev>
In-Reply-To: <139447.patch.c4035d7234d3@nixpkgs.nixlore.dev>
References: <139447@nixpkgs.nixlore.dev> <139447.patch.c4035d7234d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139447#discussion_r750526421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic-2/default.nix b/pkgs/development/tools/misc/saleae-logic-2/default.nix
> @@ -17,6 +26,9 @@ appimageTools.wrapType2 {
>        ''
>          mkdir -p $out/etc/udev/rules.d
>          cp ${appimageContents}/resources/linux/99-SaleaeLogic.rules $out/etc/udev/rules.d/
> +        mkdir -p $out/share/pixmaps
> +        ln -s ${desktopItem}/share/applications $out/share/
> +        cp ${appimageContents}/usr/share/icons/hicolor/256x256/apps/Logic.png $out/share/pixmaps/Logic.png

We have a nice setupHook called copyDesktopItems which does exactly this. It should be used instead.
