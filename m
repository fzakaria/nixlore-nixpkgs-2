From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photoprism: 221118-e58fee0fb -> 230603-378d4746a
Date: Sun, 07 May 2023 18:32:47 +0000
Message-ID: <230373.rc1186896047@nixpkgs.nixlore.dev>
In-Reply-To: <230373.patch.4c101ed35764@nixpkgs.nixlore.dev>
References: <230373@nixpkgs.nixlore.dev> <230373.patch.4c101ed35764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230373#discussion_r1186896047
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
> @@ -62,6 +62,8 @@ stdenv.mkDerivation {
>        --set PHOTOPRISM_RAWTHERAPEE_BIN ${rawtherapee}/bin/rawtherapee-cli \
>        --set PHOTOPRISM_HEIFCONVERT_BIN ${libheif}/bin/heif-convert \
>        --set PHOTOPRISM_FFMPEG_BIN ${ffmpeg}/bin/ffmpeg \
> +      --set PHOTOPRISM_IMAGEMAGICK_BIN ${imagemagick}/bin/convert \
> +      --set PHOTOPRISM_RSVGCONVERT_BIN ${librsvg}/bin/rsvg-convert \

I'm not entirely sold that this should be part of the package update.

1.) Even if we decide to always add the dependencies imagemagick and librsvg this could be done in a separate PR - or maybe in a separate commit within this PR?
2.) I'm not entirely sold if it is really necessary to add those dependencies. As far as I can tell those are only used for converting vector graphics which I'd imagine is a rather niche application of photoprism.

Anyway, thank you for taking the time to update the package, appreciated! :+1:
