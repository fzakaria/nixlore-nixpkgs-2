From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra 6 : init at 6-0-598-0
Date: Fri, 14 Aug 2020 20:29:37 +0000
Message-ID: <95422.rc470851118@nixpkgs.nixlore.dev>
In-Reply-To: <95422@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422#discussion_r470851118
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra_6.nix b/pkgs/applications/science/math/geogebra/geogebra_6.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, unzip, fetchurl, electron_6, makeWrapper, geogebra }:
> +stdenv.mkDerivation rec{
> +
> +  name = "geogebra-${version}";
> +  version = "6-0-598-0";
> +
> +  src = fetchurl {
> +    url = "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip";

Those URLs usually disappear after a while. You may want to add a second source that points to `web.archive.org` (see `pkgs.geogebra` for this).
