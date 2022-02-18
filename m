From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: create desktop item
Date: Fri, 18 Feb 2022 08:58:32 +0000
Message-ID: <160576.rc809795191@nixpkgs.nixlore.dev>
In-Reply-To: <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
References: <160576@nixpkgs.nixlore.dev> <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160576#discussion_r809795191
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -42,7 +51,10 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>  
>      install -Dt $out/bin droidcam droidcam-cli
> -    install -D icon2.png $out/share/icons/hicolor/droidcam.png
> +
> +    mkdir -p $out/share/pixmaps
> +    ln -s ${desktopItem}/share/applications $out/share/applications

Please use `copyDesktopItems` instead.
