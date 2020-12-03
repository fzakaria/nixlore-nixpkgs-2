From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gatling: 0.15 -> 0.16
Date: Thu, 03 Dec 2020 23:22:57 +0000
Message-ID: <105830.rc535719352@nixpkgs.nixlore.dev>
In-Reply-To: <105830.patch.717beb92fa7e@nixpkgs.nixlore.dev>
References: <105830@nixpkgs.nixlore.dev> <105830.patch.717beb92fa7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105830#discussion_r535719352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
> @@ -11,6 +11,15 @@ stdenv.mkDerivation {
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile --replace \
> +      'LIBOWFAT_HEADERS=$(PREFIX)/libowfat' \
> +      'LIBOWFAT_HEADERS=${libowfat}/include/libowfat'
> +    substituteInPlace Makefile --replace \
> +      'LIBOWFAT_LIBRARY=$(PREFIX)/libowfat' \
> +      'LIBOWFAT_LIBRARY=${libowfat}/lib'
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace 'LIBOWFAT_HEADERS=$(PREFIX)/libowfat' 'LIBOWFAT_HEADERS=${libowfat}/include/libowfat' \
      --replace 'LIBOWFAT_LIBRARY=$(PREFIX)/libowfat' 'LIBOWFAT_LIBRARY=${libowfat}/lib'
```
