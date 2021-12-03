From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Fri, 03 Dec 2021 18:32:59 +0000
Message-ID: <148026.c985739821@nixpkgs.nixlore.dev>
In-Reply-To: <148026@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#issuecomment-985739821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add darwin support please (tested on x86_64-darwin):
> 
> ```diff
> diff --git i/pkgs/applications/misc/athens/default.nix w/pkgs/applications/misc/athens/default.nix
> index e72cc178d3a..13568f235bd 100644
> --- i/pkgs/applications/misc/athens/default.nix
> +++ w/pkgs/applications/misc/athens/default.nix
> @@ -1,33 +1,62 @@
> -{ lib, fetchurl, appimageTools }:
> +{ lib, stdenv, fetchurl, appimageTools, undmg }:
>  
>  let
>    pname = "athens";
>    version = "2.0.0-beta.3";
>  
> -  src = fetchurl {
> -    url = "https://github.com/athensresearch/athens/releases/download/v${version}/Athens-${version}.AppImage";
> -    name = "Athens-${version}.AppImage";
> -    sha256 = "sha256-2uw2ZGdUQLST+4fqDv/mrDKFuUhv543oZsDKkYFefrA=";
> +  srcs = {
> +    x86_64-linux = fetchurl {
> +      url = "https://github.com/athensresearch/athens/releases/download/v${version}/Athens-${version}.AppImage";
> +      name = "Athens-${version}.AppImage";
> +      sha256 = "sha256-2uw2ZGdUQLST+4fqDv/mrDKFuUhv543oZsDKkYFefrA=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/athensresearch/athens/releases/download/v${version}/Athens-${version}.dmg";
> +      sha256 = "sha256-y5uJ6avGx+P4U9LzqxphDgEEO08j8rMBI+bIv9LHeLE=";
> +    };
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/athensresearch/athens/releases/download/v${version}/Athens-${version}-arm64.dmg";
> +      sha256 = "sha256-343YWaPrAFKgrxyV8m7AjmbyOElxywkA03S1gim0DFs=";
> +    };
>    };
> +  src = srcs.${stdenv.hostPlatform.system};
> +
>    appimageContents = appimageTools.extract { inherit pname version src; };
> -in
> -appimageTools.wrapType2 {
> -  inherit pname version src;
> -
> -  extraInstallCommands = ''
> -    mv $out/bin/${pname}-${version} $out/bin/${pname}
> -    install -m 444 -D ${appimageContents}/athens.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/athens.desktop \
> -      --replace 'Exec=AppRun' 'Exec=${pname}'
> -    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/athens.png \
> -      -t $out/share/icons/hicolor/512x512/apps
> -  '';
>  
>    meta = with lib; {
>      description = "Open-source knowledge graph";
>      homepage = "https://github.com/athensresearch/athens";
>      license = licenses.epl10;
>      maintainers = with maintainers; [ bbigras ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = builtins.attrNames srcs;
> +  };
> +
> +  linux = appimageTools.wrapType2 {
> +    inherit pname version src meta;
> +
> +    extraInstallCommands = ''
> +      mv $out/bin/${pname}-${version} $out/bin/${pname}
> +      install -m 444 -D ${appimageContents}/athens.desktop -t $out/share/applications
> +      substituteInPlace $out/share/applications/athens.desktop \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'
> +      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/athens.png \
> +        -t $out/share/icons/hicolor/512x512/apps
> +    '';
>    };
> -}
> +
> +  darwin = stdenv.mkDerivation {
> +    inherit pname version src meta;
> +
> +    nativeBuildInputs = [ undmg ];
> +
> +    sourceRoot = ".";
> +
> +    installPhase = ''
> +      mkdir -p $out/Applications
> +      cp -r *.app $out/Applications
> +    '';
> +  };
> +in
> +if stdenv.isDarwin
> +then darwin
> +else linux
> ```

Thanks. One small note: this is missing an or throw unsupported system to evaluate cleanly on every platform.
