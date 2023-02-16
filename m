From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonixd: package icon and desktop file
Date: Thu, 16 Feb 2023 11:56:52 +0000
Message-ID: <216629.rc1108375223@nixpkgs.nixlore.dev>
In-Reply-To: <216629.patch.8530c5e38a3c@nixpkgs.nixlore.dev>
References: <216629@nixpkgs.nixlore.dev> <216629.patch.8530c5e38a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216629#discussion_r1108375223
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonixd/default.nix b/pkgs/applications/audio/sonixd/default.nix
> @@ -19,9 +19,9 @@ appimageTools.wrapType2 rec {
>      mv $out/bin/${pname}-${version} $out/bin/${pname}
>  
>      install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> -
> -    install -m 444 -D ${appimageContents}/${pname}.png \
> -      $out/share/icons/hicolor/1024x1024/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

```suggestion
      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
```
