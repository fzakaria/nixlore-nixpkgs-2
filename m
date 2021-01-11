From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Mon, 11 Jan 2021 14:43:51 +0000
Message-ID: <108274.rc555094695@nixpkgs.nixlore.dev>
In-Reply-To: <108274.patch.9dffffeb2e55@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev> <108274.patch.9dffffeb2e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#discussion_r555094695
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -81,66 +132,77 @@ let
> [...]
>      install -Dm644 desktop/build/libs/Mindustry.jar $out/share/mindustry.jar
>      mkdir -p $out/bin
> -    makeWrapper ${jre}/bin/java $out/bin/mindustry \
> -      ${stdenv.lib.optionalString stdenv.isLinux "--prefix LD_LIBRARY_PATH : ${alsaLib}/lib"} \
> +    makeWrapper ${jdk}/bin/java $out/bin/mindustry \
>        --add-flags "-jar $out/share/mindustry.jar"
>      install -Dm644 core/assets/icons/icon_64.png $out/share/icons/hicolor/64x64/apps/mindustry.png
>      install -Dm644 ${desktopItem}/share/applications/Mindustry.desktop $out/share/applications/Mindustry.desktop

wait I think you forgot to remove this since you use copyDesktopItems
