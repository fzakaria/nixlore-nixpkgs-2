From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Thu, 06 Jan 2022 17:03:04 +0000
Message-ID: <150286.rc779701947@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r779701947
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -96,27 +101,40 @@ in mkDerivation rec {
> [...]
>  
>    cmakeFlags = [
>      "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> -    "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
> +    "-DWITH_3D=True"
> +    "-DWITH_PDAL=TRUE"
> +    "-DPYQT5_SIP_DIR=${python3Packages.pyqt5_with_qtlocation}/${python3Packages.python.sitePackages}/PyQt5/bindings"
>      "-DQSCI_SIP_DIR=${python3Packages.qscintilla-qt5}/share/sip/PyQt5"

This line has now changed on master: https://github.com/NixOS/nixpkgs/blob/88d7e0ff334177f5a5494ed2616dae195adf6136/pkgs/applications/gis/qgis/unwrapped.nix#L117
