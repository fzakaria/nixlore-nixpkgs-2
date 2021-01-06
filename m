From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Wed, 06 Jan 2021 15:08:34 +0000
Message-ID: <108402.rc552697797@nixpkgs.nixlore.dev>
In-Reply-To: <108402.rc551427607@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev> <108402.rc551427607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#discussion_r552697797
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/appgate-sdp/default.nix b/pkgs/applications/networking/appgate-sdp/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +}:
> +with stdenv.lib;
> +let
> +  deps = [ alsaLib at-spi2-atk at-spi2-core atk cairo cups curl dbus expat gdk-pixbuf glib gtk3 libuuid lttng-ust libsecret nspr nss pango python37 python37Packages.dbus-python libX11 libXScrnSaver libXcomposite libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender libXtst libxcb stdenv.cc.cc libappindicator-gtk3 ];
> +  rpath = makeLibraryPath deps + ":${stdenv.cc.cc.lib}/lib64";
> +in
> +stdenv.mkDerivation rec {
> +  name = "appgate-sdp-${version}";

I would love to use `autoPatchlfHook` instead, but it doesn't work for this particular package. After it succeeded I see some libraries with missing rpath, which prevents app from starting. I did refine the whole `patchelf` and simplified it.
