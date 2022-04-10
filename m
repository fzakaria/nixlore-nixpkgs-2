From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-tropics: init at 1.3
Date: Sun, 10 Apr 2022 19:01:02 +0000
Message-ID: <167849.rc846827812@nixpkgs.nixlore.dev>
In-Reply-To: <167849.patch.e5ca3bbc0a21@nixpkgs.nixlore.dev>
References: <167849@nixpkgs.nixlore.dev> <167849.patch.e5ca3bbc0a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167849#discussion_r846827812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      convert $name/icon.png -resize 128x128 $out/share/icons/Tropics.png
> +      for RES in 16 24 32 48 64 128 256
> +      do
> +          mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
> +          convert $name/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Tropics.png
> +      done
> +
> +      ln -s ${desktopItem}/share/applications/* $out/share/applications

Please use copyDesktopItems.
