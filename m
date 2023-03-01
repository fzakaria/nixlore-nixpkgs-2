From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.7.3 -> 2.0.1 (take 2)
Date: Wed, 01 Mar 2023 11:20:37 +0000
Message-ID: <218975.rc1121552839@nixpkgs.nixlore.dev>
In-Reply-To: <218975.patch.8da8a5640b87@nixpkgs.nixlore.dev>
References: <218975@nixpkgs.nixlore.dev> <218975.patch.8da8a5640b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218975#discussion_r1121552839
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
> @@ -12,31 +14,26 @@ stdenv.mkDerivation rec {
> [...]
>  
>    buildInputs = [
>      gtk3 lcms2 exiv2 libchamplain clutter-gtk ffmpegthumbnailer fbida
> +    libarchive djvulibre libheif openjpeg libjxl libraw lua5_3 poppler
> +    gspell libtiff libwebp
>    ];
>  
>    postInstall = ''

This sed below might also need adding more paths; it calls e.g. mogrify (imagemagick) which isn't added to PATH anywhere (it's not part of the build deps currently, so we can't add it without adding yet another dep...)

But that was already the case in 1.7, so this isn't a new problem -- I'll leave that to whoever cares.
