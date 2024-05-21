From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appimage-run: Browser redirect for login not working
Date: Tue, 21 May 2024 17:56:03 +0000
Message-ID: <256864.c2123149711@nixpkgs.nixlore.dev>
In-Reply-To: <256864@nixpkgs.nixlore.dev>
References: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864#issuecomment-2123149711
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zaesur @wueestry This is working for me:
>
> ```nix
> { appimageTools }:
> appimageTools.wrapType2 {
>   name = "omniverse-launcher";
>   src = ./omniverse-launcher-linux.AppImage;
>   extraInstallCommands = ''
>       mkdir -p $out/share/applications
>       echo "[Desktop Entry]
> Exec=omniverse-launcher  %u
> Terminal=false
> Type=Application
> Name=omniverse-launcher
> MimeType=x-scheme-handler/omniverse-launcher" > $out/share/applications/omniverse-launcher.desktop
>   '';
> }
> ```
Thanks a lot for the recipe. It works perfectly for me. A slightly modified version:
```nix
{ lib
, fetchurl
, writeText
, appimageTools
}:

  let omniverse-launcher-desktop = writeText "omniverse-launcher.desktop" ''
        [Desktop Entry]
        Exec=omniverse-launcher %u
        Terminal=false
        Type=Application
        Name=omniverse-launcher
        MimeType=x-scheme-handler/omniverse-launcher
      '';

  in appimageTools.wrapType2 {
    name = "omniverse-launcher";

    src = fetchurl {
      url = "<in case you put the image file somewhere accessible>";
      sha256 = "...";
    };

    extraInstallCommands = ''
      mkdir -p $out/share/applications
      ln -s ${omniverse-launcher-desktop} $out/share/applications/omniverse-launcher.desktop
    '';
  }
```
