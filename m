From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Sat, 22 Jul 2023 21:08:14 +0000
Message-ID: <240179.c1646672191@nixpkgs.nixlore.dev>
In-Reply-To: <240179@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#issuecomment-1646672191
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it's taken me so long to get round to review this again. I can confirm that the example does now build and run successfully for me.

> The issue I'm facing now, is that even withData = false, nix builds libpostal-data even though it doesn't link it to libpostal. So the path-info doesn't increase in size, but the disk space is still used. Do you have a recommendation on how to fix that?

It should be possible to move all the optional bits outside the main mkDerivation as let bindings:
```nix
{ lib, stdenv, fetchFromGitHub, autoreconfHook, withData ? false, fetchzip }:
let
  # languageClassifier, libpostalData and parser were not release for libpostal 1.1, using data from 1.0 instead.
  languageClassifier = fetchzip {
    url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/language_classifier.tar.gz";
    sha256 = "sha256-/Gn931Nx4UDBaiFUgGqC/NJUIKQ5aZT/+OYSlcfXva8=";
    stripRoot = false;
  };

  libpostalData = fetchzip {
    url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/libpostal_data.tar.gz";
    sha256 = "sha256-FpGCkkRhVzyr08YcO0/iixxw0RK+3Of0sv/DH3GbbME=";
    stripRoot = false;
  };

  parser = fetchzip {
    url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/parser.tar.gz";
    sha256 = "sha256-OHETb3e0GtVS2b4DgklKDlrE/8gxF7XZ3FwmCTqZbqQ=";
    stripRoot = false;
  };

  data = stdenv.mkDerivation {
    name = "libpostal-data";
    buildCommand = ''
      mkdir -p $out/data/libpostal

      ln -s ${languageClassifier}/language_classifier   $out/data/libpostal/languageClassifier
      ln -s ${libpostalData}/transliteration            $out/data/libpostal/transliteration
      ln -s ${libpostalData}/numex                      $out/data/libpostal/numex
      ln -s ${libpostalData}/address_expansions         $out/data/libpostal/address_expansions
      ln -s ${parser}/address_parser                    $out/data/libpostal/address_parser
    '';
  };
in
stdenv.mkDerivation rec {
  pname = "libpostal";
  version = "1.1";
  ...

  configureFlags = [ "--disable-data-download" ]
    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "--disable-sse2" ]
    ++ lib.optionals withData [ "--datadir=${data}/data" ];
  ...
}
```
Then the derivation only refers to `data` if `withData` is true, so `data`, `languageClassifier`, `libpostalData`, and `parser` shouldn't get evaluated and fetched unless they're needed.
