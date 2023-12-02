From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sat, 02 Dec 2023 05:00:52 +0000
Message-ID: <255185.rc1412724003@nixpkgs.nixlore.dev>
In-Reply-To: <255185.r1760780097@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.r1760780097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1412724003
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/nrfconnect/default.nix b/pkgs/tools/bluetooth/nrfconnect/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/nrfconnect.desktop $out/share/applications/nrfconnect.desktop
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nrfconnect.png \
> +      $out/share/icons/hicolor/512x512/apps/nrfconnect.png
> +    substituteInPlace $out/share/applications/nrfconnect.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

nonblocking nit: I think the fact that the package name happens to be the same as the binary name is coincidental, and shouldn't be used like this. If anything, `meta.mainProgram` would be the correct part to refer to, but it's not likely to change anytime soon so string literal is fine as well.

```suggestion
    mv $out/bin/nrfconnect-* $out/bin/nrfconnect
    install -Dm444 ${appimageContents}/nrfconnect.desktop -t $out/share/applications
    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nrfconnect.png \
      -t $out/share/icons/hicolor/512x512/apps
    substituteInPlace $out/share/applications/nrfconnect.desktop \
      --replace 'Exec=AppRun' 'Exec=nrfconnect'
```
