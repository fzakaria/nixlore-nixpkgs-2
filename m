From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectacle: add dependencies required to annotate screenshots
Date: Wed, 14 Jul 2021 00:12:23 +0000
Message-ID: <130007.rc669191024@nixpkgs.nixlore.dev>
In-Reply-To: <130007.patch.6f4921289310@nixpkgs.nixlore.dev>
References: <130007@nixpkgs.nixlore.dev> <130007.patch.6f4921289310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130007#discussion_r669191024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/spectacle.nix b/pkgs/applications/kde/spectacle.nix
> @@ -14,7 +14,7 @@ mkDerivation {
>    buildInputs = [
>      kconfig kcoreaddons kdbusaddons kdeclarative ki18n kio knotifications
>      kscreen kwidgetsaddons kwindowsystem kxmlgui libkipi qtx11extras xcb-util-cursor
> -    knewstuff kwayland
> +    knewstuff kwayland kcolorpicker kimageannotator
>    ];
>    postPatch = ''
>      substituteInPlace desktop/org.kde.spectacle.desktop.cmake \

Please set meta

```nix
  meta = with lib; {
    broken = versionOlder qtbase.version "5.15";
  };
```
