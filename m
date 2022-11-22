From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamviewer: 15.29.7 -> 15.35.7
Date: Tue, 22 Nov 2022 13:20:37 +0000
Message-ID: <202323.rc1029318793@nixpkgs.nixlore.dev>
In-Reply-To: <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
References: <202323@nixpkgs.nixlore.dev> <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202323#discussion_r1029318793
X-GitHub-Login: SuperSandro2000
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

Are those being picked up by autopatchelfHook? If they are only used for LD_LIBRARY_PATH then this is a noop.
