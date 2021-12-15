From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Wed, 15 Dec 2021 20:15:30 +0000
Message-ID: <150286.rc770008604@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r770008604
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

`grass` is currently broken on darwin, due to #126101. Suggest `withGrass` -> `(!stdenv.isDarwin && withGrass)` in all cases for now.
