From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Fri, 16 Sep 2022 10:28:02 +0000
Message-ID: <168121.rc972881142@nixpkgs.nixlore.dev>
In-Reply-To: <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev> <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#discussion_r972881142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    ln -s $out/opt/${pname}/src/app/images/icon.png $out/share/icons/hicolor/scalable/apps/${pname}.png
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications
> +  '';
> +
> +  # GSETTINGS_SCHEMAS_PATH is not set in installPhase
> +  preFixup = ''
> +    wrapProgram $out/bin/${pname} \

```suggestion
    ln -s $out/opt/popcorntime/Popcorn-Time $out/bin/popcorntime

    ln -s $out/opt/popcorntime/src/app/images/icon.png $out/share/icons/hicolor/scalable/apps/popcorntime.png
  '';

  # GSETTINGS_SCHEMAS_PATH is not set in installPhase
  preFixup = ''
    wrapProgram $out/bin/popcorntime \
```
Please use installDesktopItems
