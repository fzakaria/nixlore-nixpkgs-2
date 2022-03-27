From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgpod: reduce propagated libraries, cleanup
Date: Sun, 27 Mar 2022 14:16:23 +0000
Message-ID: <165949.rc835914192@nixpkgs.nixlore.dev>
In-Reply-To: <165949.patch.073206c8e017@nixpkgs.nixlore.dev>
References: <165949@nixpkgs.nixlore.dev> <165949.patch.073206c8e017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165949#discussion_r835914192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -27,20 +40,30 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  propagatedBuildInputs = [ glib libxml2 sqlite zlib sg3_utils
> -    gdk-pixbuf taglib libimobiledevice ];
> +  dontStrip = monoSupport;
>  
>    nativeBuildInputs = [ autoreconfHook intltool pkg-config ]
>      ++ (with perlPackages; [ perl XMLParser ])
>      ++ lib.optionals monoSupport [ mono gtk-sharp-2_0 ];

`gtk-sharp-2_0` should probably go to `buildInputs`.
