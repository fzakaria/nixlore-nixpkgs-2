From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagej: 150 -> 153
Date: Fri, 25 Jun 2021 10:26:24 +0000
Message-ID: <128077.rc658662268@nixpkgs.nixlore.dev>
In-Reply-To: <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
References: <128077@nixpkgs.nixlore.dev> <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128077#discussion_r658662268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -1,48 +1,65 @@
> [...]
> +    cp ij.jar $out/share/java
> +    cp -dR luts macros plugins $out/share
> +    mkdir $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/imagej \
> +      --add-flags "-jar $out/share/java/ij.jar -ijpath $out/share"
> +  '' + lib.optionalString stdenv.isLinux ''
> +    install -Dm644 ${icon} $out/share/icons/hicolor/128x128/apps/imagej.png
> +    install -Dm644 ${desktopItem}/share/applications/ImageJ.desktop $out/share/applications/ImageJ.desktop

Why not use copyDesktopItems?
