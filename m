From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Fri, 13 Jan 2023 02:09:24 +0000
Message-ID: <157862.rc1068847988@nixpkgs.nixlore.dev>
In-Reply-To: <157862.rc1068833128@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.rc1068833128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r1068847988
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -132,31 +138,76 @@ in mkDerivation rec {
> [...]
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgis_analysis.framework/qgis_analysis \
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgis_core.framework/qgis_core \
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgis_gui.framework/qgis_gui \
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgis_native.framework/qgis_native \
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgisgrass8.framework/qgisgrass8
> +      do
> +        echo "Manually running install_name_tool on $f"
> +        install_name_tool -change "@loader_path/../lib/libqscintilla2_qt5.dylib" "${qscintilla}/lib/libqscintilla2_qt5.dylib" $f

This was, unfortunately, done by me repeatedly building and running the .app, having it crash due to a linking error, and repeating over and over. I did at least simplify it so it can loop over the dylibs I know about. It seems like the [original build script does it with a little less targeting](https://github.com/qgis/QGIS-Mac-Packager/blob/master/qgis_bundle/qgis_bundle.bash), but it's true that this is moderately fragile. I'm open to suggestions for how to improve it -- fixDarwinDylib names was too blunt an instrument and tried to operate on lots of files in $out, and wasn't able to deal with the Frameworks, so I ended up just doing this manually.
