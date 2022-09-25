From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplebrain: init at 0.18.5
Date: Sun, 25 Sep 2022 14:08:15 +0000
Message-ID: <192883.rc979412021@nixpkgs.nixlore.dev>
In-Reply-To: <192883.patch.bc6bea7274ba@nixpkgs.nixlore.dev>
References: <192883@nixpkgs.nixlore.dev> <192883.patch.bc6bea7274ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192883#discussion_r979412021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/samplebrain/default.nix b/pkgs/applications/audio/samplebrain/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    categories = [ "Audio" ];
> +  };
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp samplebrain $out/bin
> +    install -m 444 -D ${desktopItem}/share/applications/${pname}.desktop $out/share/applications/${pname}.desktop
> +    install -m 444 -D desktop/${pname}.svg $out/share/icons/hicolor/scalable/apps/${pname}.svg
> +  '';

```suggestion
  };

  installPhase = ''
    mkdir -p $out/bin
    cp samplebrain $out/bin
    install -m 444 -D desktop/samplebrain.svg $out/share/icons/hicolor/scalable/apps/samplebrain.svg
  '';
  
```
Please use copyDesktopItems to copy the generate desktop file(s)
