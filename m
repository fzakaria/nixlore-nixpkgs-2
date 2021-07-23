From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.19.7 -> 3.21.0
Date: Fri, 23 Jul 2021 21:10:35 +0000
Message-ID: <130849.rc675867759@nixpkgs.nixlore.dev>
In-Reply-To: <130849.rc673520284@nixpkgs.nixlore.dev>
References: <130849@nixpkgs.nixlore.dev> <130849.rc673520284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130849#discussion_r675867759
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -16,12 +16,15 @@ stdenv.mkDerivation rec {
> [...]
> 
>    src = fetchurl {
>      url = "${meta.homepage}files/v${lib.versions.majorMinor version}/cmake-${version}.tar.gz";
>      # compare with https://cmake.org/files/v${lib.versions.majorMinor version}/cmake-${version}-SHA-256.txt
> -    sha256 = "sha256-WKFfDVagr8zDzFNxI0/Oc/zGyPnb13XYmOUQuDF1WI4=";
> +    # Upstream posts a hex encoded sha256, but to compare it with the output of
> +    # Nix 2.4 you need to convert it to base64 format with
> +    # `echo <hex> | xxd -r -p | base64`

> though I'm not really sure what the benefit of comparing the hash is; if the download is tampered with, the hash is served from the same site and would presumably be tampered with as well, and the download is done over https and declares its Content-Length so there's no risk of truncation [which would cause the file to fail to unpack anyway]

You're making a good point here, we don't seem to get any extra safety from comparing to the upstream hash. I guess I'll delete the entire comment. At least I learned about `nix(-)hash`.
