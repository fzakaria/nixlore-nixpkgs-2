From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: adapt and update to 3.0.7
Date: Fri, 25 Aug 2023 17:23:11 +0000
Message-ID: <243779.rc1305942478@nixpkgs.nixlore.dev>
In-Reply-To: <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
References: <243779@nixpkgs.nixlore.dev> <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243779#discussion_r1305942478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -1,45 +1,37 @@
> [...]
> -    cp ${desktopItem}/share/applications/* $out/share/applications
> -    cp -r ${appimageContents}/usr/share/icons/ $out/share/
> +    mv $out/bin/{${name},${pname}}
> +    install -Dm444 ${appimageContents}/launcher.desktop $out/share/applications/${pname}.desktop
> +    install -Dm444 ${appimageContents}/launcher.png $out/share/pixmaps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}' \
> +      --replace 'Icon=launcher' 'Icon=${pname}'

We shouldn't be using pname here so often
