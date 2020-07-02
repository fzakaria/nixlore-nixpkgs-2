From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Thu, 02 Jul 2020 15:29:19 +0000
Message-ID: <91422.rc449086246@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc445797937@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc445797937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r449086246
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>      "BINDIR=$(out)/bin"
>      "MANDIR=$(out)/man"
>      "LOCALEDIR=$(out)/share/locale"
> +    "PKG_CONFIG=${buildPackages.pkgconfig}/bin/${buildPackages.pkgconfig.targetPrefix}pkg-config"

see e.g. https://github.com/NixOS/nixpkgs/pull/91457 for the $PKG_CONFIG variable
