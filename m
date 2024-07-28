From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebro: init at 0.11.0
Date: Sun, 28 Jul 2024 20:32:31 +0000
Message-ID: <221238.rc1694319741@nixpkgs.nixlore.dev>
In-Reply-To: <221238@nixpkgs.nixlore.dev>
References: <221238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221238#discussion_r1694319741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cerebro/default.nix b/pkgs/applications/misc/cerebro/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out/bin $out/share/${pname} $out/share/applications $out/share/icons/hicolor/512x512
> +
> +    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
> +    cp -a ${appimageContents}/cerebro.desktop $out/share/applications/${pname}.desktop
> +    cp -a ${appimageContents}/usr/share/icons/hicolor/512x512/apps $out/share/icons/hicolor/512x512
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

Please don't use pname wherever possible
