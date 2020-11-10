From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gst-plugins-bad does not build on Darwin
Date: Tue, 10 Nov 2020 23:02:21 +0000
Message-ID: <103274.c725019593@nixpkgs.nixlore.dev>
In-Reply-To: <103274@nixpkgs.nixlore.dev>
References: <103274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103274#issuecomment-725019593
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, our [good old friend](https://github.com/NixOS/nixpkgs/issues/41340) `Argument list too long`. You can try the following patch:
> 
> ```diff
> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> index 88c9f9a385a..a29fad8a4c9 100644
> --- a/pkgs/development/libraries/gstreamer/bad/default.nix
> +++ b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -116,16 +116,18 @@ in stdenv.mkDerivation rec {
>      meson
>      ninja
>      pkgconfig
> +    orc # for orcc
>      python3
>      gettext
>      gobject-introspection
>    ] ++ optionals stdenv.isLinux [
> -    wayland-protocols
> +    wayland # for wayland-scanner
>    ];
>  
>    buildInputs = [
>      gst-plugins-base
>      orc
> +    gobject-introspection
>      faad2
>      libass
>      libkate
> @@ -179,6 +181,7 @@ in stdenv.mkDerivation rec {
>    ] ++ optionals stdenv.isLinux [
>      bluez
>      wayland
> +    wayland-protocols
>    ] ++ optionals (!stdenv.isDarwin) [
>      # wildmidi requires apple's OpenAL
>      # TODO: package apple's OpenAL, fix wildmidi, include on Darwin
> @@ -282,6 +285,9 @@ in stdenv.mkDerivation rec {
>      "-Dapplemedia=disabled"
>    ];
>  
> +  # Argument list too long on Darwin
> +  strictDeps = true;
> +
>    postPatch = ''
>      patchShebangs \
>        scripts/extract-release-date-from-doap-file.py
> ```

Perfect. This worked fine for me!
