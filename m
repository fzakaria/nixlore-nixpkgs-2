From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Fri, 13 Jan 2023 02:09:58 +0000
Message-ID: <157862.rc1068848214@nixpkgs.nixlore.dev>
In-Reply-To: <157862.rc1068833282@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.rc1068833282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r1068848214
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -132,31 +138,76 @@ in mkDerivation rec {
> [...]
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgis_core.framework/qgis_core \
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgis_gui.framework/qgis_gui \
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgis_native.framework/qgis_native \
> +             $out/Applications/QGIS.app/Contents/Frameworks/qgisgrass8.framework/qgisgrass8
> +      do
> +        echo "Manually running install_name_tool on $f"
> +        install_name_tool -change "@loader_path/../lib/libqscintilla2_qt5.dylib" "${qscintilla}/lib/libqscintilla2_qt5.dylib" $f
> +        install_name_tool -change "@loader_path/../lib/libqt5keychain.dylib" "${qtkeychain}/lib/libqt5keychain.dylib" $f

Good catch -- will revise.
