From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 01:57:24 +0000
Message-ID: <105846.rc536933191@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.6e72d500c21e@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.6e72d500c21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r536933191
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -27,7 +35,7 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ glib libxml2 sqlite zlib sg3_utils
>      gdk-pixbuf taglib libimobiledevice ];
>  
> -  nativeBuildInputs = [ gettext intltool pkgconfig ]
> +  nativeBuildInputs = [ automake autoconf gettext intltool libtool pkgconfig ]

The more common way to do this is to use the `autoreconfHook`, see the manual section [Package setup hooks](https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks), this part:

>  Autoconf
>
> The `autoreconfHook` derivation adds `autoreconfPhase`, which runs autoreconf, libtoolize and automake, essentially preparing the configure script in autotools-based builds. Most autotools-based packages come with the configure script pre-generated, but this hook is necessary for a few packages and when you need to patch the package’s configure scripts.

It works this way: https://github.com/NixOS/nixpkgs/blob/308cdda0d1fb2a195b5f488fd0670cd29198b5a6/pkgs/top-level/all-packages.nix#L115-L117

https://github.com/NixOS/nixpkgs/blob/308cdda0d1fb2a195b5f488fd0670cd29198b5a6/pkgs/build-support/setup-hooks/autoreconf.sh#L1-L7
