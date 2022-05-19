From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/gear: 22.04.0 -> 22.04.1
Date: Thu, 19 May 2022 18:04:09 +0000
Message-ID: <172733.rc877375564@nixpkgs.nixlore.dev>
In-Reply-To: <172733.rc877328309@nixpkgs.nixlore.dev>
References: <172733@nixpkgs.nixlore.dev> <172733.rc877328309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172733#discussion_r877375564
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/calligra/default.nix b/pkgs/applications/office/calligra/default.nix
> @@ -30,18 +30,23 @@ mkDerivation rec {
> [...]
>        name = "build_c++17_poppler.patch";
>        url = "https://github.com/archlinux/svntogit-packages/raw/bbbe35f97eb1033798f1cf95d427890168598199/trunk/068cd9ae.patch";
>        sha256 = "sha256-d9/ILwSeW+ov11DF191hzIaUafO/rjQrAeONwqDSKbA=";
>      })
> +    # Fixes for building calligra with modern poppler[-qt5]
> +    (fetchpatch {
> +      name = "calligra-poppler-22.03.patch";
> +      url = "https://invent.kde.org/office/calligra/-/commit/236bacbe.patch";

Done; amended to avoid commit history spam
