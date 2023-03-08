From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlens: init at 6.4.5
Date: Wed, 08 Mar 2023 22:18:16 +0000
Message-ID: <209778.rc1130126473@nixpkgs.nixlore.dev>
In-Reply-To: <209778.patch.a283502cd21b@nixpkgs.nixlore.dev>
References: <209778@nixpkgs.nixlore.dev> <209778.patch.a283502cd21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209778#discussion_r1130126473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openlens/default.nix b/pkgs/applications/networking/cluster/openlens/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      install -m 444 -D ${appimageContents}/open-lens.desktop $out/share/applications/${pname}.desktop
> +      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/open-lens.png \
> +         $out/share/icons/hicolor/512x512/apps/${pname}.png
> +
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Icon=open-lens' 'Icon=${pname}' \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';

```suggestion
  extraInstallCommands = ''
    mv $out/bin/${pname}-${version} $out/bin/${pname}

    install -m 444 -D ${appimageContents}/open-lens.desktop $out/share/applications/${pname}.desktop
    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/open-lens.png \
       $out/share/icons/hicolor/512x512/apps/${pname}.png

    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Icon=open-lens' 'Icon=${pname}' \
      --replace 'Exec=AppRun' 'Exec=${pname}'
  '';
```
