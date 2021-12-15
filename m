From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Wed, 15 Dec 2021 21:26:06 +0000
Message-ID: <150286.rc770051550@nixpkgs.nixlore.dev>
In-Reply-To: <150286.rc770008604@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.rc770008604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r770051550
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

It turns out it's actually a pretty small fix: wxwidgets just shouldn't ever build webkitgtk while webkitgtk is broken (https://github.com/NixOS/nixpkgs/blob/a0dbe47318bbab7559ffbfa7c4872a517833409f/pkgs/development/libraries/wxwidgets/3.1/default.nix#L62). I'll submit a PR for that so that no workaround here is needed.
