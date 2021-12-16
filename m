From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Thu, 16 Dec 2021 14:00:10 +0000
Message-ID: <150286.rc770562884@nixpkgs.nixlore.dev>
In-Reply-To: <150286.rc770008604@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.rc770008604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r770562884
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

See #150908 for the wxwidgets fix. There's still a few other issues with grass, so if those can't get resolved then it still may be better to disable grass to get QGIS to still build at all.

In addition, `pdal` also doesn't work on darwin, due to its dependence on https://github.com/asmaloney/libE57Format, which currently is linux only (see https://github.com/asmaloney/libE57Format/issues/48). I'm not very versed in how static versus dynamic libraries play a role in nix, so I'm not sure what is needed to make that derivation cross-platform compatible. Until then, `pdal` should probably be disabled and excluded as a build input for darwin.
