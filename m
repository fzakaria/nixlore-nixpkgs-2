From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: backporting Qt < 5.14 fix
Date: Tue, 19 Jan 2021 19:12:31 +0000
Message-ID: <103802.c763067042@nixpkgs.nixlore.dev>
In-Reply-To: <103802@nixpkgs.nixlore.dev>
References: <103802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103802#issuecomment-763067042
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> QQmlApplicationEngine failed to load component
> qrc:/qml/ElisaMainWindow.qml:175:13: Type HeaderBar unavailable
> qrc:/qml/HeaderBar.qml:11:1: module "QtGraphicalEffects" is not installed
> ```
> 
> And applying this patch makes it work:
> 
> ```
> diff --git i/pkgs/applications/kde/elisa.nix w/pkgs/applications/kde/elisa.nix
> index 9a51aa786fa..ee45202fe54 100644
> --- i/pkgs/applications/kde/elisa.nix
> +++ w/pkgs/applications/kde/elisa.nix
> @@ -7,6 +7,7 @@
>  , qtmultimedia
>  , qtquickcontrols2
>  , qtwebsockets
> +, qtgraphicaleffects
>  , kconfig
>  , kcmutils
>  , kcrash
> @@ -36,6 +37,7 @@ mkDerivation rec {
>      kirigami2
>      qtmultimedia
>      qtquickcontrols2
> +    qtgraphicaleffects
>      qtwebsockets
>    ];
>  
> ```

Problems with missing QtGraphicalEffects in application using Kirigami may have been fixed in unstable by #108331.
