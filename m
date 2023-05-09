From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapbox-gl-native: fix build
Date: Tue, 09 May 2023 23:16:49 +0000
Message-ID: <230970.rc1189211921@nixpkgs.nixlore.dev>
In-Reply-To: <230970.patch.23bff8f3e088@nixpkgs.nixlore.dev>
References: <230970@nixpkgs.nixlore.dev> <230970.patch.23bff8f3e088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230970#discussion_r1189211921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-native/default.nix b/pkgs/development/libraries/mapbox-gl-native/default.nix
> @@ -35,6 +35,7 @@ mkDerivation rec {
>        url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-compilation.patch?h=mapbox-gl-native";
>        hash = "sha256-KgJHyoIdKdnQo+gedns3C+mEXlaTH/UtyQsaYR1T3iI=";
>      })
> +    ./0001-Fix-narrowing-conversion-warning-error.patch

We prefer using `fetchpatch` over commiting unmodified patches into nixpkgs.

https://github.com/mapbox/mapbox-gl-native/commit/2955d0e479f57a39a0af4a0fa7ca7683455cca58.patch
