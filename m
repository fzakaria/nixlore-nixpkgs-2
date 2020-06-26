From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Fri, 26 Jun 2020 14:23:31 +0000
Message-ID: <91422.rc446215507@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc445797937@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc445797937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r446215507
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>      "BINDIR=$(out)/bin"
>      "MANDIR=$(out)/man"
>      "LOCALEDIR=$(out)/share/locale"
> +    "PKG_CONFIG=${buildPackages.pkgconfig}/bin/${buildPackages.pkgconfig.targetPrefix}pkg-config"

Hmm. The setup hook from pkg-config will already define the environment variable. I guess from the look of it this Makefile might have trouble picking up definitions from the environment. Maybe try patching it to use `?=` instead of `=`?, and I bet we can get a lot of those `makeFlags`.
