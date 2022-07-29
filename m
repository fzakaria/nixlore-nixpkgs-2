From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 1.0.10
Date: Fri, 29 Jul 2022 14:39:57 +0000
Message-ID: <179081.rc933342092@nixpkgs.nixlore.dev>
In-Reply-To: <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
References: <179081@nixpkgs.nixlore.dev> <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179081#discussion_r933342092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tradingview/default.nix b/pkgs/applications/office/tradingview/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      # desktop file and icon
> +      mkdir -p "$out/share/${pname}"
> +      cp -R resources "$out/share/${pname}"
> +      install -Dm644 meta/gui/${pname}.desktop "$out/share/applications/${pname}.desktop"
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Icon=''${SNAP}/meta/gui/icon.png' 'Icon=${pname}' \
> +        --replace 'Categories=Finance;' 'Categories=Office;Finance'
> +      install -Dm644 meta/gui/icon.png $out/share/pixmaps/${pname}.png

```suggestion
      mkdir -p "$out/share/tradingview"
      cp -R resources "$out/share/tradingview"
      install -Dm644 meta/gui/tradingview.desktop "$out/share/applications/tradingview.desktop"
      substituteInPlace $out/share/applications/tradingview.desktop \
        --replace 'Icon=''${SNAP}/meta/gui/icon.png' 'Icon=tradingview' \
        --replace 'Categories=Finance;' 'Categories=Office;Finance'
      install -Dm644 meta/gui/icon.png $out/share/pixmaps/tradingview.png
```
