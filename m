From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Fri, 06 Aug 2021 06:30:02 +0000
Message-ID: <130827.rc683980878@nixpkgs.nixlore.dev>
In-Reply-To: <130827.rc683898818@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev> <130827.rc683898818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#discussion_r683980878
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -46,22 +46,33 @@ in mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkg-config cmake ninja python3 wrapGAppsHook wrapQtAppsHook removeReferencesTo ];
> +  nativeBuildInputs = [
> +    pkg-config cmake ninja python3 wrapGAppsHook wrapQtAppsHook
> +    extra-cmake-modules
> +  ];
>  
>    buildInputs = [
>      qtbase qtimageformats gtk3 libsForQt5.kwayland libsForQt5.libdbusmenu lz4 xxHash

It resulted in two places where Qt's version is specified, independently:

I backported new `tdesktop` to older NixOS, where default `Qt` is `5.12`
Changing `qt5.callPackage` to `qt515.callPackage` was not enough to chose `5.15`, because these `libsForQt5` still pointed to default `pkgs.qt5` (which is 5.12).

As `tdesktop` tends to use bleeding edge versions of C++, Qt and other deps, eventually someone else will hit into the problem compiling it together with two different `Qt`s
