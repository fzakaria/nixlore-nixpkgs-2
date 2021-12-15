From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Wed, 15 Dec 2021 20:28:41 +0000
Message-ID: <150286.rc770016661@nixpkgs.nixlore.dev>
In-Reply-To: <150286.rc770008604@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.rc770008604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r770016661
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -96,27 +101,40 @@ in mkDerivation rec {
>      qscintilla
>      qtserialport
>      qtxmlpatterns
> +    qt3d
> +    pdal
> +    zstd
>    ] ++ lib.optional withGrass grass

Upon further thought, it's not totally clear to me why grass should fundamentally be dependent on webkitgtk. I suppose this is still a stopgap to get qgis to even build on darwin, while it might be possible to go deeper into grass/wxwidgets/etc in parallel to figure out how darwin can still keep grass even while leaving out webkitgtk while it's broken.
