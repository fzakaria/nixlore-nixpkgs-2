From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QGIS 3.28 -> QGIS 3.32.2
Date: Tue, 22 Aug 2023 23:35:18 +0000
Message-ID: <250571.rc1302298235@nixpkgs.nixlore.dev>
In-Reply-To: <250571.rc1301316214@nixpkgs.nixlore.dev>
References: <250571@nixpkgs.nixlore.dev> <250571.rc1301316214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250571#discussion_r1302298235
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -120,36 +120,50 @@ in mkDerivation rec {
> [...]
>          gmajor = lib.versions.major grass.version;
>          gminor = lib.versions.minor grass.version;
>        in "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
>      );
>  
> -  dontWrapGApps = true; # wrapper params passed below
> +  qtWrapperArgs = [
> +    "--set QT_QPA_PLATFORM_PLUGIN_PATH $out/lib/qt-plugins/platforms"

Again an experiment to be removed.
