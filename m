From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:13:38 +0000
Message-ID: <97256.rc484087831@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.dd8233b72d07@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.dd8233b72d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484087831
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
> @@ -82,9 +84,7 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0"; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
>  
>    postPatch = ''
> -    patchShebangs autogen.sh
> -
> -    sed ${stdenv.lib.escapeShellArg "s&DBUS_SESSION_SERVICE_DIR=.*&DBUS_SESSION_SERVICE_DIR=`$PKG_CONFIG --variable session_bus_services_dir dbus-1 | sed -e 's,/usr/share,\${datarootdir},g' | sed 's|^|$out|'`&g"} -i configure.ac
> +    sed ${stdenv.lib.escapeShellArg "s|dbus_services_dir = .*|dbus_services_dir = 'share/dbus-1/services'|g"} -i meson.build

this `sed` is obsolete since the definition in the meson.build is supremely compatible  with nixos https://github.com/linuxmint/cinnamon-screensaver/blob/master/meson.build#L46
