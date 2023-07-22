From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: build gdk-pixbuf loader and thumbnailer
Date: Sat, 22 Jul 2023 12:07:45 +0000
Message-ID: <244723.rc1271288367@nixpkgs.nixlore.dev>
In-Reply-To: <244723.rc1271279867@nixpkgs.nixlore.dev>
References: <244723@nixpkgs.nixlore.dev> <244723.rc1271279867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244723#discussion_r1271288367
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -29,14 +36,17 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    makeWrapper
>    ];
>  
>    buildInputs = [
> +    gdk-pixbuf

Good catch... which makes me wonder, does `makeWrapper ${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer` pick the correct `gdk-pixbuf`?

EDIT: yeah I guess `pkgsHostTarget` is the default.
