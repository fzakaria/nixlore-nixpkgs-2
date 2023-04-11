From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qnotero: fix desktop file
Date: Tue, 11 Apr 2023 17:10:00 +0000
Message-ID: <225761.rc1163110000@nixpkgs.nixlore.dev>
In-Reply-To: <225761.patch.214850d75e70@nixpkgs.nixlore.dev>
References: <225761@nixpkgs.nixlore.dev> <225761.patch.214850d75e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225761#discussion_r1163110000
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qnotero/default.nix b/pkgs/applications/office/qnotero/default.nix
> @@ -26,6 +26,13 @@ python3Packages.buildPythonPackage rec {
>      wrapQtApp "$out"/bin/qnotero
>    '';
>  
> +  postInstall = ''
> +    mkdir $out/share
> +    mv $out/usr/share/applications $out/share/applications
> +    substituteInPlace $out/share/applications/qnotero.desktop \
> +      --replace "Icon=" "Icon=$out"

It would be nice if the icon can just be set to the icon name and the icon be linked into the default icon Dir so that it can be changed by themes.
```suggestion
      --replace "Icon=/usr/share/qnotero/resources/light/qnotero.png" "Icon=qnotero"
    
    mkdir -p $out/share/icons/hicolor/64x64/apps
    ln -s $out/usr/share/qnotero/resources/light/qnotero.png \
      $out/share/icons/hicolor/64x64/apps/qnotero.png
```
