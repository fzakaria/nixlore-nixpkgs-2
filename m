From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Thu, 25 Jun 2020 19:46:00 +0000
Message-ID: <91422.rc445797937@nixpkgs.nixlore.dev>
In-Reply-To: <91422.patch.65ce697d10fa@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.patch.65ce697d10fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r445797937
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>      "BINDIR=$(out)/bin"
>      "MANDIR=$(out)/man"
>      "LOCALEDIR=$(out)/share/locale"
> +    "PKG_CONFIG=${buildPackages.pkgconfig}/bin/${buildPackages.pkgconfig.targetPrefix}pkg-config"

Isn't there a `$PKG_CONFIG` variable available now? (So you don't have to have all that nix code.)
