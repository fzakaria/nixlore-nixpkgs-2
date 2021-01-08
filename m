From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramboxpro: Migrate to using an AppImage
Date: Fri, 08 Jan 2021 17:57:04 +0000
Message-ID: <108787.rc554102277@nixpkgs.nixlore.dev>
In-Reply-To: <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
References: <108787@nixpkgs.nixlore.dev> <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108787#discussion_r554102277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
> @@ -46,6 +13,27 @@ stdenv.mkDerivation rec {
> [...]
> +  appimageTools.wrapType2 rec {
> +    inherit name src;
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
> +
> +      cp ${desktopItem}/share/applications/* $out/share/applications
> +

```suggestion
      cp ${desktopItem}/share/applications/* $out/share/applications
```
