From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Thu, 30 Nov 2023 18:14:50 +0000
Message-ID: <240179.rc1411093947@nixpkgs.nixlore.dev>
In-Reply-To: <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev> <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#discussion_r1411093947
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpostal/default.nix b/pkgs/development/libraries/libpostal/default.nix
> @@ -1,6 +1,37 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, withData ? false, fetchzip }:
> +let
> +  # languageClassifier, libpostalData and parser were not release for libpostal 1.1, using data from 1.0 instead.
> +  languageClassifier = fetchzip {
> +    url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/language_classifier.tar.gz";
> +    sha256 = "sha256-/Gn931Nx4UDBaiFUgGqC/NJUIKQ5aZT/+OYSlcfXva8=";

Nowadays the following is more common and recommended:

```suggestion
    hash = "sha256-/Gn931Nx4UDBaiFUgGqC/NJUIKQ5aZT/+OYSlcfXva8=";
```

Same for the other hashes.
