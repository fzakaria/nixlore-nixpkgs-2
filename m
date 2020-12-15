From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 15 Dec 2020 10:03:18 +0000
Message-ID: <106599.rc543207106@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc543173366@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc543173366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r543207106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/pkgs/srcs.nix b/pkgs/applications/radio/gnuradio/pkgs/srcs.nix
> @@ -0,0 +1,112 @@
> +{ lib
> +, ver
> +, pkgs
> +}:
> +
> +let
> +  knownSrcs = {

Good question. If you'll look at the modified expressions of the packages, you'll see there's isn't much there at all (besides osmosdr - the most complicated one). The reason they got so simplified is because they are built with `gnuradio.callPackage`'s `mkDerivation` which wraps `stdenv.mkDerivation` with `nativeBuildInputs` and `buildInputs` that are used in the unwrapped gnuradio's derivation - and that usually sums up all that is needed for these packages.

If modifications are needed for a gnuradio package based on the version of gnuradio itself, it's possible to import `gnuradio` in the expression of the package and add conditionals based on `gnuradio.versionAttrs`.

I checked (not with `nixpkgs-review`, but manually) that all attributes that hydra will build, build. For instance the attribute `gnuradioMinimal.pkgs.rds` doesn't build because rds 3.8 needs it's gnuradio (3.8) to be built with swig and python support which `gnuradioMinimal` is built without.
