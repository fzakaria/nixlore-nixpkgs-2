From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra 6 : init at 6-0-598-0
Date: Fri, 14 Aug 2020 12:43:17 +0000
Message-ID: <95422.rc470600336@nixpkgs.nixlore.dev>
In-Reply-To: <95422.r467540492@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev> <95422.r467540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422#discussion_r470600336
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra_6.nix b/pkgs/applications/science/math/geogebra/geogebra_6.nix
> @@ -0,0 +1,42 @@
> [...]
> +    makeWrapper ${stdenv.lib.getBin electron_6}/bin/electron $out/bin/geogebra --add-flags "$out/resources/app"
> +        chmod +x $out/bin/geogebra
> +        install -Dm644 "${desktopItem}/share/applications/"* \
> +          -t $out/share/applications/
> +
> +        install -Dm644 "${srcIcon}" \
> +          "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
> +  '';

The indentation is broken here.

Suggestion:
```
  installPhase = ''
    mkdir -p $out/libexec/geogebra/ $out/bin
    cp -r GeoGebra-linux-x64/{resources,locales} "$out/"
    makeWrapper ${stdenv.lib.getBin electron_6}/bin/electron $out/bin/geogebra --add-flags "$out/resources/app"
    chmod +x $out/bin/geogebra
    install -Dm644 "${desktopItem}/share/applications/"* \
      -t $out/share/applications/

    install -Dm644 "${srcIcon}" \
      "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
  '';
```
