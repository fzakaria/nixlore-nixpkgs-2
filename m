From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mc: dont add libX11.so on darwin
Date: Mon, 26 Jul 2021 17:56:05 +0000
Message-ID: <131592.rc676823357@nixpkgs.nixlore.dev>
In-Reply-To: <131592.rc676809018@nixpkgs.nixlore.dev>
References: <131592@nixpkgs.nixlore.dev> <131592.rc676809018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131592#discussion_r676823357
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mc/default.nix b/pkgs/tools/misc/mc/default.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
>    postFixup = ''
>      # remove unwanted build-dependency references
>      sed -i -e "s!PKG_CONFIG_PATH=''${PKG_CONFIG_PATH}!PKG_CONFIG_PATH=$(echo "$PKG_CONFIG_PATH" | sed -e 's/./0/g')!" $out/bin/mc
> -
> +  '' + lib.optionalString (!stdenv.isDarwin) ''

Sounds like a good approach. On Linux (and other UNIX-like systems as well, e.g. FreeBSD), we typically have X11 at our disposal as a display manager. On macOS, we only need an X display server in very rare cases.
