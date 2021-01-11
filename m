From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramboxpro: Migrate to using an AppImage
Date: Mon, 11 Jan 2021 13:45:53 +0000
Message-ID: <108787.rc555056208@nixpkgs.nixlore.dev>
In-Reply-To: <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
References: <108787@nixpkgs.nixlore.dev> <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108787#discussion_r555056208
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
> @@ -46,6 +13,23 @@ stdenv.mkDerivation rec {
> [...]
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
> +      cp ${desktopItem}/share/applications/* $out/share/applications
> +      cp ${appimageContents}/usr/share/icons/hicolor/256x256/apps/ramboxpro.png $out/share/icons/hicolor/256x256/apps/ramboxpro.png
> +    '';
> +  };
> +
>    meta = with stdenv.lib; {

`stdenv.lib` is deprecated. Please use `lib`.
