From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Imagemagick: modernize package options
Date: Thu, 14 Jul 2022 17:31:02 +0000
Message-ID: <181459.rc921410186@nixpkgs.nixlore.dev>
In-Reply-To: <181459.patch.322ed64cf9b2@nixpkgs.nixlore.dev>
References: <181459@nixpkgs.nixlore.dev> <181459.patch.322ed64cf9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181459#discussion_r921410186
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/6.x.nix b/pkgs/applications/graphics/ImageMagick/6.x.nix
> @@ -30,35 +49,47 @@ stdenv.mkDerivation rec {
> [...]
> -        "--with-gslib"
> -      ]
> -    ++ lib.optionals (stdenv.hostPlatform.isMinGW)
> -      [ "--enable-static" "--disable-shared" ] # due to libxml2 being without DLLs ATM
> -    ;
> +  configureFlags = [
> +    "--with-frozenpaths"
> +    (lib.withFeatureAs (arch != null) "gcc-arch" arch)

Is `--without-gcc-arch` default, or will it automatically do `--without-gcc-arch` with the `lib.withFeatureAs` function?
