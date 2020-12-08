From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Tue, 08 Dec 2020 05:02:30 +0000
Message-ID: <103338.rc538037123@nixpkgs.nixlore.dev>
In-Reply-To: <103338.rc538021888@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.rc538021888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r538037123
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, fetchFromGitLab, fetchFromGitHub, pkg-config, meson, ninja,
> +  git, criterion, wrapGAppsHook, gtk3, libconfig, gnuplot, opencv,
> +  fftwFloat, cfitsio, gsl, exiv2, curl, librtprocess, ffmpeg,
> +
> +  # Optional deps
> +  libraw ? null, libtiff ? null, libpng ? null, libjpeg ? null,

Use case is there but weak. Someone may want a slimmed down build that only includes dependencies used in their camera & astro-processing workflow (since they don't tend to change quickly over time). Latest commit solves the optional dep ordering issue so i'm marking this resolved but I can drop the optional logic and make only fully featured builds supported if you think that's the cleaner way to go.
