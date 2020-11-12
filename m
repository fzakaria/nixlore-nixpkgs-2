From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix fetch sources for five packages: ghc, xmlto, libdevil, cyrus-sasl, python3Packages.memcached
Date: Thu, 12 Nov 2020 12:40:58 +0000
Message-ID: <103542.rc522076327@nixpkgs.nixlore.dev>
In-Reply-To: <103542.patch.6f170dcedc63@nixpkgs.nixlore.dev>
References: <103542@nixpkgs.nixlore.dev> <103542.patch.6f170dcedc63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103542#discussion_r522076327
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -3,9 +3,10 @@
>  , bash, getopt, makeWrapper }:
>  
>  stdenv.mkDerivation rec {
> -  name = "xmlto-0.0.28";
> +  pname = "xmlto";
> +  version = "0.0.28";
>    src = fetchurl {
> -    url = "http://fedorahosted.org/releases/x/m/xmlto/${name}.tar.bz2";

Seems like there is a handful of other packages referencing fedorahosted.org. Seeing as that was retired, those also need this fixed (eventually).
