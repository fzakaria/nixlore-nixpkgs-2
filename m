From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] advanced-rest-client: init at 17.0.9
Date: Wed, 12 Jun 2024 13:57:14 +0000
Message-ID: <247651.rc1636517048@nixpkgs.nixlore.dev>
In-Reply-To: <247651.patch.7dfc6224fabe@nixpkgs.nixlore.dev>
References: <247651@nixpkgs.nixlore.dev> <247651.patch.7dfc6224fabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247651#discussion_r1636517048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/advanced-rest-client/package.nix b/pkgs/by-name/ad/advanced-rest-client/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share
> +    cp -rt $out/share ${desktopItem}/share/applications
> +    chmod -R +w $out/share
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

```suggestion
    install -m 444 -D ${appimageContents}/advanced-rest-client.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/advanced-rest-client.desktop \
      --replace 'Exec=AppRun' 'Exec=advanced-rest-client'
```
using pname like this is an anti pattern
