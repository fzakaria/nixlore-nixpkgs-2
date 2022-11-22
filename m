From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamviewer: 15.29.7 -> 15.35.7
Date: Tue, 22 Nov 2022 13:37:07 +0000
Message-ID: <202323.rc1029337184@nixpkgs.nixlore.dev>
In-Reply-To: <202323.rc1029318793@nixpkgs.nixlore.dev>
References: <202323@nixpkgs.nixlore.dev> <202323.rc1029318793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202323#discussion_r1029337184
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -21,19 +39,36 @@ mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapQtAppsHook ];
> -  buildInputs = [ dbus getconf qtbase qtwebkit qtwebengine qtx11extras libX11 ];
> -  propagatedBuildInputs = [ qtquickcontrols ];
> +  buildInputs = [ dbus getconf qtbase qtwebengine qtx11extras libX11 icu63 ];

good point. Only some are used for autopatchelf. I removed the unnecessary ones
